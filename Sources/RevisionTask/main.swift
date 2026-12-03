// 12SWE Revision Task — Class Picnic
//
// Created by YOUR NAME HERE.
// Created on DATE HERE.


// TASK ONE — Set up the picnic
// Create a constant called `budget` with a value of 20.0 dollars.
// Create a variable called `totalCost` with a starting value of 0.0 dollars.
// Create a variable called `shoppingList` containing an array of two strings,
//     "Apples" and "Crackers".



// TASK TWO — Add an item
// Use print() to ask the user which item they would like to buy.
// Use readLine() and if let to safely unwrap their answer.
// If successful, append the item to shoppingList and print the updated array.
// Otherwise, print "No item entered."



// TASK THREE — Calculate the cost of the new item
// Ask how many units the user wants to buy, then ask for the price per unit.
// Store each answer from readLine() in a separate constant.
// Use if let to unwrap both answers and safely convert the quantity to Int
//     and the price to Double.
// If successful, multiply Double(quantity) by the unit price and add the
//     result to totalCost. Print totalCost and the amount left in the budget.
// If either conversion fails, print a message explaining what to enter.



// TASK FOUR — Explain your decisions
// Add a comment above the budget declaration explaining why it uses let.
// Add a comment above the calculation explaining why the quantity needs
//     to be converted to Double before multiplication.



// 12SWE Revision Task — Class Picnic
//
// Created by YOUR NAME HERE.
// Created on DATE HERE.

// TASK ONE — Constants and variables
// Create a constant called `budget` with a value of 20.0 dollars.
// Create a variable called `totalCost` with a starting value of 0.0 dollars.



// TASK TWO — String input
// Use print() to ask the user to name a drink for the picnic.
// Use readLine() and if let to safely unwrap the answer.
// Store the drink name in a variable called `drinkName`. Give it the starting
//     value "Water" so it still has a value if readLine() returns nil.



// TASK THREE — Conversions and basic maths
// Ask how many bottles to buy and how much one bottle costs.
// Use if let to unwrap each answer and safely convert the quantity to Int
//     and the price per bottle to Double.
// If both conversions succeed, convert the quantity to Double, multiply it
//     by the price per bottle, and add the result to totalCost.
// Print the total cost and the amount remaining in the budget.
// If either conversion fails, print an example of valid input.



// TASK FOUR — Informative comments
// Add a comment above `budget` explaining why it uses let.
// Add a comment above the multiplication explaining why the quantity
//     needs to be converted to Double.



// TASK FIVE — Create and modify an array
// Create a variable called `shoppingList` containing an array of two
//     strings, "Apples" and "Crackers".
// Replace "Apples" with "Bananas" using its array index.
// Append the value of `drinkName` to the end of the array.



// TASK SIX — Loop through the array
// Use a for loop to visit every item in shoppingList.
// Inside the loop, print "Pack " followed by the item name.



// CHECK YOUR WORK
// Enter "Juice", 3 and 2.50. The total should be $7.50, with $12.50 left.
// Your loop should print these three lines in order:
// Pack Bananas
// Pack Crackers
// Pack Juice
