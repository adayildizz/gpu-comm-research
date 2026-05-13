#include <stdio.h>

__global__ void summ(int *a ,int *b , int *c){

    int i = threadIdx.x;
    c[i] = a[i] + b[i];
}

int main(){
    int n = 10;
    int a[10], b[10] , c[10];
    int *d_a, *d_b, *d_c; // d prefix for device (GPU)
    
    // CPU dizilerini doldur 
    for (int i = 0; i < n; i++){
        a[i] = i;
        b[i] = i*2;
    }

    // GPUda bellek ayırma
    cudaMalloc(&d_a, n*sizeof(int));
    cudaMalloc(&d_b, n*sizeof(int));
    cudaMalloc(&d_c, n*sizeof(int));

    // copy from cpu to gpu
    cudaMemcpy(d_a, a, n*sizeof(int), cudaMemcpyHostToDevice);
    cudaMemcpy(d_b, b, n*sizeof(int), cudaMemcpyHostToDevice);
    
    // kerneli 10 thread ile çalıştırma
    summ<<<1,10>>>(d_a, d_b,d_c);

    // sonucu gpudan cpuya geri al
    cudaMemcpy(c, d_c, n*sizeof(int), cudaMemcpyDeviceToHost);


      for (int i = 0; i < n; i++){
       printf("%d + %d = %d\n", a[i], b[i], c[i]);
    }
    //cleanup
    cudaFree(d_a);
    cudaFree(d_b);
    cudaFree(d_c);
    return 0;

}