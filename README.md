# Sumdog recruitment - Pair programming exercise

We have started work on a simple quiz app, where users answer multiple choice
questions on multiplication. The current version of the code includes question
display and naive logic for choosing the next question. The goal today is to
extend this by adding reporting and adaptivity. 

## Reporting

Every 10 questions, the user should be taken to a results page which shows the
questions they have answered, corrections for any they got wrong and their
accuracy for this period. Clicking “Continue” takes them back to answering
questions.

![wireframe](./public/wireframe.png)

## Adaptivity 

After 10 questions, the level of questions the user is being asked should be
re-evaluated. If their accuracy has been above 70% they should move up, if their
accuracy has been below 30% they should move down. Otherwise they stay at the
same level. There are 5 levels, 1 - 5. Each user will be created with their
initial level set to level 2.  

## Data

The data model is detailed below, and ActiveRecord models have already been
created with required relationships to represent this in Rails. Question, answer
and level data has been seeded.  

![schema diagram](./public/schema.png)
