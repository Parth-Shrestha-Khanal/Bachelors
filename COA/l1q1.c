#include<stdio.h>

 int main()
 {
    int a=1111, b=1010, cin=0;
    int s, c, sum=0, carry=0;
    while(a>0 || b>0 || cin>0)
    {
        s = a%10;
        c = b%10;
        sum = (s ^ c ^ cin);
        carry = (s & c) | (cin & (s ^ c));
        printf("%d", sum);
        cin = carry;
        a/=10;
        b/=10;
    }
    return 0;
 }
