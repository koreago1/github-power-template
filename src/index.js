/**
 * Returns a greeting message for the GitHub Power Template starter project.
 * @param {string} [name='GitHub']
 * @returns {string}
 */
export function greet(name = 'GitHub') {
  const target = String(name).trim() || 'GitHub';
  return `Hello, ${target}! All GitHub power features are ready.`;
}

if (import.meta.url === `file://${process.argv[1]}`) {
  console.log(greet(process.argv[2]));
}
