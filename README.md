# ATM Simulator System

A comprehensive ATM (Automated Teller Machine) simulator built in Java with Swing GUI and MySQL database integration.

## Features

- **User Registration**: Complete 3-step signup process
- **Secure Login**: Card number and PIN authentication
- **Banking Operations**:
  - Cash Deposit
  - Cash Withdrawal
  - Fast Cash (predefined amounts)
  - Balance Enquiry
  - PIN Change
  - Mini Statement
- **Security**: SQL injection prevention with prepared statements
- **Input Validation**: Comprehensive validation for all user inputs
- **Transaction Limits**: Deposit and withdrawal limits for security

## Prerequisites

1. **Java Development Kit (JDK)** 8 or higher
2. **MySQL Server** 5.7 or higher
3. **MySQL JDBC Driver** (mysql-connector-java)
4. **JCalendar Library** for date picker (jcalendar-1.4.jar)

## Database Setup

1. Install and start MySQL Server
2. Run the database setup script:
   ```sql
   mysql -u root -p < database_setup.sql
   ```
3. This will create:
   - Database: `bankmanagementsystem`
   - Required tables with proper relationships
   - Sample test data

## Project Setup

1. **Clone/Download** the project
2. **Add Libraries** to your IDE:
   - MySQL Connector JAR
   - JCalendar JAR
3. **Configure Database Connection**:
   - Update `Conn.java` if needed (default: localhost:3306)
   - Username: root
   - Password: root

## Running the Application

1. **Compile** all Java files
2. **Run** the main class: `Login.java`
3. **Test Login**:
   - Card Number: `1234567890123456`
   - PIN: `1234`

## Project Structure

```
ATM-Simulator-System/
├── src/ASimulatorSystem/
│   ├── Login.java              # Main login interface
│   ├── Conn.java               # Database connection
│   ├── Signup.java             # User registration (Page 1)
│   ├── Signup2.java            # Additional details (Page 2)
│   ├── Signup3.java            # Account creation (Page 3)
│   ├── Transactions.java       # Main transaction menu
│   ├── Deposit.java            # Cash deposit
│   ├── Withdrawl.java          # Cash withdrawal
│   ├── FastCash.java           # Quick cash withdrawal
│   ├── BalanceEquiry.java      # Balance check
│   ├── Pin.java                # PIN change
│   ├── MiniStatement.java      # Transaction history
│   └── icons/                  # UI images
├── database_setup.sql          # Database creation script
└── README.md                   # This file
```

## Security Features

- **Prepared Statements**: Prevents SQL injection attacks
- **Input Validation**: Validates all user inputs
- **Transaction Limits**: 
  - Maximum deposit: Rs. 50,000
  - Maximum withdrawal: Rs. 10,000
- **PIN Security**: 4-digit PIN validation
- **Card Number Validation**: 16-digit card number format

## Transaction Limits

- **Deposit**: Rs. 1 - Rs. 50,000
- **Withdrawal**: Rs. 1 - Rs. 10,000
- **Fast Cash**: Rs. 100, 500, 1000, 2000, 5000, 10000

## Error Handling

- Database connection errors
- Invalid input validation
- Insufficient balance checks
- Network connectivity issues
- Proper user feedback for all operations

## Future Enhancements

- Password encryption
- Transaction receipts
- Account statements
- Multiple account support
- Admin panel
- Audit logging

## Troubleshooting

1. **Database Connection Issues**:
   - Verify MySQL server is running
   - Check connection credentials in `Conn.java`
   - Ensure database exists

2. **Compilation Errors**:
   - Verify all JAR files are in classpath
   - Check Java version compatibility

3. **Runtime Errors**:
   - Check database tables exist
   - Verify sample data is inserted
   - Check console for detailed error messages

## License

This project is for educational purposes only.

## Contact

For issues or questions, please check the error logs and ensure all prerequisites are properly installed.