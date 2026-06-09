import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/expense_model.dart';

class FirestoreService {
  final CollectionReference _usersCollection = FirebaseFirestore.instance.collection('users');

  // Create user document
  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    try {
      await _usersCollection.doc(uid).set({
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Error creating user: $e');
    }
  }

  // Get all users stream
  Stream<List<UserModel>> getAllUsers() {
    return _usersCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList();
    });
  }

  // Delete user
  Future<void> deleteUser(String userId) async {
    try {
      await _usersCollection.doc(userId).delete();
    } catch (e) {
      throw Exception('Error deleting user: $e');
    }
  }

  final CollectionReference _expensesCollection = FirebaseFirestore.instance.collection('expenses');

  // Get user's expenses stream
  Stream<List<ExpenseModel>> getUserExpenses(String userId) {
    return _expensesCollection
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => ExpenseModel.fromFirestore(doc)).toList());
  }

  // Add expense
  Future<void> addExpense(ExpenseModel expense) async {
    try {
      await _expensesCollection.add(expense.toFirestore());
    } catch (e) {
      throw Exception('Error adding expense: $e');
    }
  }

  // Update expense
  Future<void> updateExpense(String expenseId, ExpenseModel expense) async {
    try {
      await _expensesCollection.doc(expenseId).update(expense.toFirestore());
    } catch (e) {
      throw Exception('Error updating expense: $e');
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      await _expensesCollection.doc(expenseId).delete();
    } catch (e) {
      throw Exception('Error deleting expense: $e');
    }
  }

  // Get user total expenses stream
  Stream<double> getUserTotal(String userId) {
    return _expensesCollection
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ExpenseModel.fromFirestore(doc).amount)
            .fold(0.0, (sum, amount) => sum + amount));
  }
}
