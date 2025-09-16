#include <iostream>
#include <cstdlib>  // rand(), srand(), RAND_MAX
#include <ctime>    // time()
using namespace std;

int main() {
    // 1) Show RAND_MAX
    cout << "RAND_MAX = " << RAND_MAX << "\n\n";

    // 2) Fixed seed -> same sequence every run
    srand(1);
    cout << "=== Using fixed seed (1) ===\n";
    cout << "Random: " << rand() << "\n";
    cout << "Random: " << rand() << "\n";
    cout << "Random: " << rand() << "\n\n";

    // 3) Time-based seed -> different each run
    srand(time(0));
    cout << "=== Using time(0) as seed ===\n";
    cout << "Random: " << rand() << "\n";
    cout << "Random: " << rand() << "\n";
    cout << "Random: " << rand() << "\n\n";

    // 4) Dice roll (1–6)
    int dice1 = rand() % 6 + 1;
    int dice2 = rand() % 6 + 1;
    cout << "=== Dice Roll ===\n";
    cout << "You rolled " << dice1 << " and " << dice2
         << " (sum = " << dice1 + dice2 << ")\n\n";

    // 5) Random number in [50, 100]
    int num = rand() % (100 - 50 + 1) + 50;
    cout << "=== Random number between 50 and 100 ===\n";
    cout << num << "\n";

    return 0;
}

