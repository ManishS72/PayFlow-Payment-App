
import 'package:flutter/material.dart';
import 'package:payflow/providers/transaction_provider.dart';
import 'package:payflow/models/transaction_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController amountController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().fetchTransactions();
    });
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wallet = context.watch<TransactionProvider>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF080D2B),
              Color(0xFF0B1035),
              Color(0xFF080B26),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, Manish",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Welcome back to PayFlow",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Balance Card
                Container(
                  width: double.infinity,
                  height: 200,
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF4935C8),
                        Color(0xFF302080),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total Balance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "₹${wallet.balance}.00",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "**** **** **** 4589",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.account_balance_wallet_outlined,
                            size: 35,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Quick Action
                const Text(
                  "Quick Action",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    _quickAction(
                      icon: Icons.send_rounded,
                      title: "Send",
                      subtitle: "Money",
                      onTap: () {},
                    ),
                    const SizedBox(width: 10),
                    _quickAction(
                      icon: Icons.download_done_rounded,
                      title: "Receive",
                      subtitle: "Money",
                      onTap: () {},
                    ),
                    const SizedBox(width: 10),
                    _quickAction(
                      icon: Icons.add_circle_outline_rounded,
                      title: "Add",
                      subtitle: "Money",
                      onTap: () => showAddMoneyDialog(context),
                    ),
                    const SizedBox(width: 10),
                    _quickAction(
                      icon: Icons.history_rounded,
                      title: "History",
                      subtitle: "",
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Recent Transactions Heading
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Recent Transactions",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "See All",
                        style: TextStyle(
                          color: Colors.purple,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                // Transactions List
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (wallet.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (wallet.errorMessage != null) {
                        return Center(
                          child: Text(
                            wallet.errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                            ),
                          ),
                        );
                      }

                      if (wallet.transactions.isEmpty) {
                        return const Center(
                          child: Text(
                            "No transactions found",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: wallet.transactions.length,
                        itemBuilder: (context, index) {
                          final transaction =
                              wallet.transactions[index];

                          return Card(
                            color: const Color(0xFF302080),
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: Color(0xFF4935C8),
                                child: Icon(
                                  Icons.account_balance_wallet,
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(
                                transaction.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                "${transaction.date} • ${transaction.status}",
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                              trailing: Text(
                                "${transaction.type == 'credit' ? '+' : '-'}₹${transaction.amount}",
                                style: TextStyle(
                                  color: transaction.type == 'credit'
                                      ? Colors.greenAccent
                                      : Colors.redAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _quickAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: const Color(0xFF302080),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 30,
                color: Colors.white,
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void showAddMoneyDialog(BuildContext context) {
    final walletProvider = context.read<TransactionProvider>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Money"),
          content: TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: "Enter amount",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                final amount = int.tryParse(amountController.text);

                if (amount == null || amount <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Enter a valid amount"),
                    ),
                  );
                  return;
                }

                walletProvider.balanceUpdate(amount);

                final transaction = TransactionModel(
                  id: DateTime.now()
                      .millisecondsSinceEpoch
                      .toString(),
                  title: "Add Money",
                  amount: amount.toDouble(),
                  type: "credit",
                  status: "success",
                  date: DateTime.now().toString().split(" ")[0],
                );

                walletProvider.addTransaction(transaction);

                amountController.clear();
                Navigator.pop(context);
              },
              child: const Text("Add Money"),
            ),
          ],
        );
      },
    );
  }
}
