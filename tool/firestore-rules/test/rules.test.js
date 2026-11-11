const { readFileSync } = require('node:fs');
const path = require('node:path');
const { describe, it, before, after } = require('node:test');
const {
  initializeTestEnvironment,
  assertFails,
  assertSucceeds,
} = require('@firebase/rules-unit-testing');

const rules = readFileSync(
  path.join(__dirname, '../../../firestore.rules'),
  'utf8',
);

describe('TODO のセキュリティルール', () => {
  /** @type {import('@firebase/rules-unit-testing').RulesTestEnvironment} */
  let env;

  before(async () => {
    env = await initializeTestEnvironment({
      projectId: 'fluttertodo-mpk-dev',
      firestore: { rules },
    });
  });

  after(async () => {
    await env.cleanup();
  });

  it('本人は読み書きできる', async () => {
    const db = env.authenticatedContext('user-a').firestore();
    const ref = db.doc('users/user-a/todos/todo-1');
    await assertSucceeds(ref.set({ title: '牛乳', completed: false }));
    await assertSucceeds(ref.get());
  });

  it('別のユーザーは読み書きできない', async () => {
    const owner = env.authenticatedContext('user-a').firestore();
    await assertSucceeds(
      owner.doc('users/user-a/todos/todo-2').set({ title: '秘密' }),
    );
    const other = env.authenticatedContext('user-b').firestore();
    await assertFails(other.doc('users/user-a/todos/todo-2').get());
    await assertFails(
      other.doc('users/user-a/todos/todo-2').set({ title: '改ざん' }),
    );
  });

  it('未認証は読み書きできない', async () => {
    const db = env.unauthenticatedContext().firestore();
    await assertFails(db.doc('users/user-a/todos/todo-3').get());
    await assertFails(db.doc('users/user-a/todos/todo-3').set({ title: 'x' }));
  });
});
