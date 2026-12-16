#include<stdio.h>

 int decimaltobinary(int n)
 {
   int binary = 0, i = 1;

    if(n < 0)
        n = 16 + n;

    while(n > 0)
    {
        binary = binary + (n % 2) * i;
        n = n / 2;
        i = i * 10;
    }

    return binary;
 }

 int binarytodecimal(int n)
 {
    int decimal = 0, i = 1;

    while(n > 0)
    {
        decimal = decimal + (n % 10) * i;
        n = n / 10;
        i = i * 2;
    }

    return decimal;
 }

 int sum(int a, int b)
 {
    int cin = 0, s, c;
    int sum = 0, i = 1;

    for(int j = 0; j < 4; j++)
    {
        s = a%10;
        c = b%10;

        sum += ((s + c + cin) % 2) * i;
        cin = (s + c + cin) / 2;

        i *=  10;
        a /= 10;
        b /= 10;
    }

    return sum;
 }

 int twoscomplement(int n)
 {
    int complement = 1111 - n;
    return sum(complement, 1);
 }

 void asr(int *a, int *q, int *q1)
 {
    int sign = *a / 1000;
    int last = *a % 10;

    *q1 = *q % 10;

    *q = last * 1000 + *q / 10;

    *a = sign * 1000 + *a / 10;
 }

 int main()
 {
    int multiplicand, multiplier;
    int a = 0, m, q, q1 = 0;
    int i, result;

    printf("Enter multiplicand: ");
    scanf("%d", &multiplicand);

    printf("Enter multiplier: ");
    scanf("%d", &multiplier);

    a = 0;
    m = decimaltobinary(multiplicand);
    q = decimaltobinary(multiplier);

    for(i = 0; i < 4; i++)
    {
        printf("\nStep %d:\n", i + 1);

        if(q%10==0 && q1==1)
        {
            printf("A = A + M\n");
            a = sum(a, m);
        }
        else if(q%10==1 && q1==0)
        {
            printf("A = A - M\n");
            a = sum(a, twoscomplement(m));
        }
        else
        {
            printf("No operation\n");
        }

        printf("Before ASR:\n");
        printf("A = %04d Q = %04d Q-1 = %d\n", a, q, q1);

        asr(&a, &q, &q1);

        printf("After ASR:\n");
        printf("A = %04d Q = %04d Q-1 = %d\n", a, q, q1);
    }

    result = a * 10000 + q;

    printf("\nFinal Binary Product = %08d\n", result);

    result = binarytodecimal(result);

    if(result >= 128)
        result = result - 256;

    printf("Decimal Product = %d\n", result);

    return 0;
 }
