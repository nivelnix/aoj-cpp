#include <iostream>
int main()
{
    int a = 0, x[10000] = {0};
    while (true)
    {
        std::cin >> x[a];
        if (x[a] == 0)
            break;
        a++;
    }
    for (int i = 0; i < a; i++)
    {
        std::cout << "Case " << i + 1 << ": " << x[i] << std::endl;
    }
    return 0;
}