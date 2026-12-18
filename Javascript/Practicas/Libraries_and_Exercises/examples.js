/**
 * examples.js — exercise script for the chapter «Libraries and exercises», in JavaScript
 *
 * HOW TO USE IT
 *   With Node, from this folder: node examples.js (or, in VS Code, «Run and Debug»).
 */

// Load the library (its path, relative to this folder)
const {sumUpTo, arithmeticMean} = require("../../Librerias/example.js");

// The sum of the first numbers, one by one
console.log(sumUpTo(10));

// Check the result with the formula n(n+1)/2
const n = 100;
if (sumUpTo(n) !== n * (n + 1) / 2) throw new Error("the sum does not match the formula");

// The mean of the first n numbers is (n + 1) / 2
console.log(arithmeticMean([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]), (10 + 1) / 2);
