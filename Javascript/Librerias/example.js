/**
 * example.js — the JavaScript library of the example codex
 *
 * The JavaScript version of Example.jl. The codex's JavaScript libraries are
 * in this folder ([codigo.javascript] librerias in libro.toml) and a block
 * loads them with load:
 *
 *     load("example.js")
 *     sumUpTo(10)
 *     arithmeticMean([2, 4, 9])
 *
 * Each function has its JSDoc comment (the one that starts with /**): the
 * pages' pop-up help comes from it (task «Regenerate the tooltip help index»).
 */

/**
 * The sum of the first `n` natural numbers, adding them one by one (and not
 * with the formula n(n+1)/2: that way the algorithm can be seen).
 * @param {number} n - how many numbers are added
 * @returns {number} the sum
 */
function sumUpTo(n) {
  let total = 0;
  for (let i = 1; i <= n; i++) total += i;
  return total;
}

/**
 * The arithmetic mean of the numbers `xs`: their sum divided by how many there are.
 * @param {number[]} xs - the numbers
 * @returns {number}
 */
const arithmeticMean = (xs) => {
  let total = 0;
  for (const x of xs) total += x;
  return total / xs.length;
};

// (in Node, for the exercise scripts: const {sumUpTo, arithmeticMean} = require("../../Librerias/example.js"))
if (typeof module !== "undefined" && module.exports) module.exports = {sumUpTo, arithmeticMean};
