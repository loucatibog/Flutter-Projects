import 'package:flutter/material.dart';
import 'package:gym_app/components/exercise_tile.dart';
import 'package:gym_app/data/workout_data.dart';
import 'package:provider/provider.dart';

class WorkoutPage extends StatefulWidget {
  final String workoutName;
  const WorkoutPage({super.key, required this.workoutName});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  // checkbox was checked
  void onCheckBoxChanged(String workoutName, String exerciseName) {
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).checkOffExercise(workoutName, exerciseName);
  }

  // text controllers
  final exerciseNameController = TextEditingController();
  final weightNameController = TextEditingController();
  final repsNameController = TextEditingController();
  final setsNameController = TextEditingController();

  // save workout
  void save() {
    // get exercise name from text controller
    String newExerciseName = exerciseNameController.text;
    String weight = weightNameController.text;
    String reps = repsNameController.text;
    String sets = setsNameController.text;

    // add exercise to workoutdata list
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).addExercise(widget.workoutName, newExerciseName, weight, reps, sets);

    // pop dialog box
    Navigator.pop(context);
    clear();
  }

  // cancel workout
  void cancel() {
    Navigator.pop(context);
    clear();
  }

  // clear controllers
  void clear() {
    exerciseNameController.clear();
    weightNameController.clear();
    repsNameController.clear();
    setsNameController.clear();
  }

  // create new exercise
  void createNewExercise() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Add a new exercise'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // exercise name
                TextField(controller: exerciseNameController),

                // weights
                TextField(controller: weightNameController),

                // reps
                TextField(controller: repsNameController),

                // sets
                TextField(controller: setsNameController),
              ],
            ),
            actions: [
              // save button
              MaterialButton(onPressed: save, child: Text("Save")),
              // cancel button
              MaterialButton(onPressed: cancel, child: Text("Cancel")),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder:
          (context, value, child) => Scaffold(
            appBar: AppBar(title: Text(widget.workoutName)),
            floatingActionButton: FloatingActionButton(
              onPressed: createNewExercise,
              child: Icon(Icons.add),
            ),
            body: ListView.builder(
              itemCount: value.numberOfExercisesInWorkout(widget.workoutName),
              itemBuilder:
                  (context, index) => ExerciseTile(
                    exerciseName:
                        value
                            .getRelevantWorkout(widget.workoutName)
                            .exercises[index]
                            .name,
                    weight:
                        value
                            .getRelevantWorkout(widget.workoutName)
                            .exercises[index]
                            .weight,
                    reps:
                        value
                            .getRelevantWorkout(widget.workoutName)
                            .exercises[index]
                            .reps,
                    sets:
                        value
                            .getRelevantWorkout(widget.workoutName)
                            .exercises[index]
                            .sets,
                    isCompleted:
                        value
                            .getRelevantWorkout(widget.workoutName)
                            .exercises[index]
                            .isCompleted,
                    onCheckBoxChanged:
                        (val) => onCheckBoxChanged(
                          widget.workoutName,
                          value
                              .getRelevantWorkout(widget.workoutName)
                              .exercises[index]
                              .name,
                        ),
                  ),
            ),
          ),
    );
  }
}
