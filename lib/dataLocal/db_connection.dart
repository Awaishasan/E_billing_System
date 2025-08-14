import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  // singleton
  DBHelper._();

  static final String REGISTER_USER = "registerUser";
  static final String USER_ID = 'id';
  static final String USER_NAME = 'name';
  static final String USER_PHONE = 'phone';
  static final String USER_EMAIL = 'email';
  static final String USER_PASSWORD = 'password';
  static final String USER_ROLE = 'role';

  //customer Table
  static final String CUSTOMER = "customer";
  static final String CUSTOMER_ID = "Id";
  static final String CUSTOMER_NAME = "name";
  static final String CUSTOMER_PHONE = "phone";
  static final String CUSTOMER_EMAIL = "email";
  static final String CUSTOMER_ADDRESS = "address";

  // bill table

  static final String BILLING = "BILLING";
  static final String BILL_ID = "id";
  static final String CUSTOMERID = "customerId";
  static final String UNITCONSUMED = "unit_consumed";
  static final String TAX = "tax";
  static final String CHARGES = "charges";
  static final String TOTAL = 'total';
  static final String STARTDATE = "startDate";
  static final String DUEDATE = "dueDate";
  static final String STATUS = "status";
  static final String BILL_AFTER_DUE_DATE = "bill_after_due_date";
  static const String TOTAL_PAID = "total_paid";

  static final String TARIFFS = 'tariffs';
  static final String ID = "TARIFF_ID";
  static final String RATE1 = "RATE1";
  static final String RATE2 = "RATE2";
  static final String RATE3 = "RATE3";
  static final String STARTING_DATE = "starting_date";

  static final String NOTIFICATION = 'notification';
  static final String NOTIF_ID = 'Not_ID';
  static final String CUSTOMEREMAIL = 'customer_email';
  static final String MESSAGE = 'message';
  static final String CREATED_AT = 'created_at';

  //payment

  static const String PAYMENT_TABLE = "payments";
  static const String PAYMENT_ID = "payment_id";

  static const String PAYMENT_DATE = "payment_date";
  static const String AMOUNT_PAID = "amount_paid";


  // complaint
  static final String COMPAINT_TABLE = 'complaints';
  static final String COMPLAINT_ID = 'complaint_id';
  static final String customer_id = 'customer_Id';
  static final String COMPLAIN_MESSAGE = "COMPLAIN_MESSAGE";
  static final String CREATE_AT = "CREATE_At";

  // db instance
  static final DBHelper getInstance = DBHelper._();

  Database? myDB;

  Future<Database> getDB() async {

    if (myDB != null) {
      return myDB!;
    } else {
      myDB = await openDB();

      return myDB!;
    }
  }

  Future<void> deleteDatabaseFile() async {
    if (myDB != null && myDB!.isOpen) {
      await myDB!.close();
      myDB = null;
      print("Database connection closed.");
    }



    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, "eBillingDB.db");

    if (await File(dbPath).exists()) {
      await File(dbPath).delete();
      print("Database deleted at $dbPath");
    } else {
      print("No existing database to delete.");
    }
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();

    String dbPath = join(appDir.path, "eBillingDB.db");

    return await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 4,
        onCreate: (db, version) async {
          // create all table here----------
          db.execute(
            "create table $REGISTER_USER ($USER_ID INTEGER PRIMARY KEY AUTOINCREMENT, "
            "$USER_NAME TEXT ,"
            " $USER_PHONE TEXT ,"
            "$USER_EMAIL TEXT UNIQUE,"
            "$USER_PASSWORD TEXT ,"
            "$USER_ROLE TEXT )",
          );

          // create customer table
          await db.execute(
            "CREATE TABLE $CUSTOMER ("
            "$CUSTOMER_ID INTEGER PRIMARY KEY AUTOINCREMENT, "
            "$CUSTOMER_NAME TEXT NOT NULL, "
            "$CUSTOMER_PHONE TEXT NOT NULL, "
            "$CUSTOMER_EMAIL TEXT NOT NULL, "
            "$CUSTOMER_ADDRESS TEXT NOT NULL)",
          );

          // await db.execute("DROP TABLE IF EXISTS $BILLING");

          await db.execute(
            "CREATE TABLE $BILLING("
            "$BILL_ID INTEGER PRIMARY KEY AUTOINCREMENT,"
            "$CUSTOMERID INT,"
            "$UNITCONSUMED INT,"
            "$TAX DECIMAL(10, 2),"
            "$CHARGES DECIMAL(10, 2),"
            "$TOTAL DECIMAL(10, 2),"
            "$STARTDATE DATETIME DEFAULT CURRENT_TIMESTAMP,"
            "$DUEDATE DATE,"
            "$STATUS TEXT,"
            "$BILL_AFTER_DUE_DATE DECIMAL(10,2),"
            "FOREIGN KEY ($CUSTOMERID) REFERENCES $CUSTOMER($CUSTOMER_ID)"
            ")",
          );
          await db.execute(
            "CREATE TABLE $TARIFFS("
            "$ID INTEGER PRIMARY KEY AUTOINCREMENT,"
            "$RATE1 REAL,"
            "$RATE2 REAL,"
            "$RATE3 REAL,"
            "$STARTING_DATE TEXT)",
          );


          await db.execute(""
              "CREATE TABLE $COMPAINT_TABLE("
              "$COMPLAINT_ID INTEGER PRIMARY KEY AUTOINCREMENT,"
              "$customer_id INTEGER,"
              "$COMPLAIN_MESSAGE TEXT NOT NULL,"
              "$CREATE_AT TEXT NOT NULL)",);

          // await db.execute(
          //   "CREATE TABLE $NOTIFICATION("
          //   "$NOTIF_ID INTEGER PRIMARY KEY AUTOINCREMENT,"
          //   "$CUSTOMEREMAIL TEXT,"
          //   "$MESSAGE TEXT,"
          //   "$CREATED_AT TEXT)",
          // );

          await db.execute('''
          CREATE TABLE $PAYMENT_TABLE (
          $PAYMENT_ID INTEGER PRIMARY KEY AUTOINCREMENT,
          $BILL_ID INTEGER NOT NULL,
          $PAYMENT_DATE DATETIME DEFAULT CURRENT_TIMESTAMP,
          $AMOUNT_PAID DECIMAL(10,2) NOT NULL,
          FOREIGN KEY ($BILL_ID) REFERENCES $BILLING($BILL_ID)
          )
          ''');

          // Direct insert instead of calling ensureAdminExists()
          await db.insert(REGISTER_USER, {
            USER_NAME: 'Admin',
            USER_PHONE: '03176089294',
            USER_EMAIL: 'admin@gmail.com',
            USER_PASSWORD: 'admin123',
            USER_ROLE: 'admin',
          });



          print("Admin inserted directly during DB creation.");
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          if (oldVersion < 4) { await db.execute("DROP TABLE IF EXISTS $NOTIFICATION");

          // Recreate notification table with correct columns
          await db.execute(
            "CREATE TABLE $NOTIFICATION("
                "$NOTIF_ID INTEGER PRIMARY KEY AUTOINCREMENT,"
                "$CUSTOMEREMAIL TEXT,"
                "$MESSAGE TEXT,"
                "$CREATED_AT TEXT)",
          );

          print("Notification table recreated with correct columns");
          }
        },
      ),
    );
  }

  // All Queries

  Future<void> insertUser(Map<String, dynamic> userData) async {
    var db = await getDB();
    await db.insert(REGISTER_USER, userData);
  }

  // insert a customer here
  Future<int> insertCustomer(Map<String, dynamic> customer) async {
    var db = await getDB();
    return await db.insert("$CUSTOMER", customer);
  }

  // getting a customer here
  Future<List<Map<String, dynamic>>> getCustomers() async {
    var db = await getDB();
    return await db.query("$CUSTOMER");
  }
  // insert bills

  Future<void> insertBill(Map<String, dynamic> billData) async {
    try {
      final db = await getDB();
      await db.insert("$BILLING", billData);
      print("Bill inserted successfully: $billData");
    } catch (e) {
      print("Failed to insert bill: $e");
    }
  }
}
