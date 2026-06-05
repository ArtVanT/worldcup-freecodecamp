#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

Do not change code above this line. Use the PSQL variable above to query your database.
awk -F',' 'NR>1{print $3; print $4}' games.csv | sort -u | while read TEAM
do
if [[ -n $TEAM ]]
then $PSQL "insert into teams (name) values ('$TEAM')"
fi
done

# When you run your insert_data.sh script, 
# it should insert a row for each line in the games.csv file (other than the top line of the file).
# There should be 32 rows. Each row should have every column filled in with the appropriate info. 
# Make sure to add the correct ID's from the teams table (you cannot hard-code the values)




tail -n +2 games.csv | while IFS=',' read YEAR ROUND WINNER_NAME OPPONENT_NAME WINNER_GOALS OPPONENT_GOALS
do 

WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER_NAME'")

OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT_NAME'")

$PSQL "insert into games ( year, round, winner_id, opponent_id, winner_goals, opponent_goals) values ( $YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)"
done
