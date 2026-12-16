#include<stdio.h>
#include<math.h>

 int binarytodecimal(int n)
 {
   int decimal=0, i=0;
   while (n>0)
   {
      decimal = decimal + (n%10)*pow(2,i);
      n/=10;
      i++;
   }
   return decimal;
 }

 int decimaltobinary(int n)
 {
   int binary=0, i=0;
   char a[10];
   while (n>0)
   {
      a[i] = n%2;
      n/=2;
      i++;
   }
   for (i=i-1; i>=0; i--)
   {
      binary = binary*10 + a[i];
   }
   return binary;
 }

 int main()
 {
   int binary=1111, decimal;
   decimal = binarytodecimal(binary);
   printf("Decimal equivalent of %d is %d\n", binary, decimal);
   binary = decimaltobinary(decimal);
   printf("Binary equivalent of %d is %d\n", decimal, binary);
   return 0;
 }
