/**
 * Returns a greeting message for the GitHub Power Template starter project.
 * @param {string} [name='GitHub']
 * @returns {string}
 */
export function greet(name = 'GitHub') {
  const target = String(name).trim() || 'GitHub';
  return `Hello, ${target}! All GitHub power features are ready.`;
}

/**
 * Lists the GitHub feature categories enabled by this template.
 * @returns {string[]}
 */
export function getTemplateFeatures() {
  return [
    'ci-cd',
    'codeql',
    'dependabot',
    'dependency-review',
    'secret-scanning',
    'release-automation',
    'slsa-provenance',
    'openssf-scorecard',
    'github-pages',
    'rulesets',
    'tag-protection',
    'codespaces',
    'copilot-instructions',
  ];
}

if (import.meta.url === `file://${process.argv[1]}`) {
  console.log(greet(process.argv[2]));
}
