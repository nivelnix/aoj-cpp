#include <iostream>

int main()
{
    int a, b, c;
    std::cin >> a >> b >> c;
    if (a > b)
    {
        a ^= b ^= a ^= b;
    }
    if (a > c)
    {
        a ^= c ^= a ^= c;
    }
    if (b > c)
    {
        b ^= c ^= b ^= c;
    }
    std::cout << a << " " << b << " " << c << '\n';
}
