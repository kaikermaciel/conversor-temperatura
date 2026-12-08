export function fahrenheitParaCelsius(fahrenheit: number): string {
  return ((fahrenheit - 32) * 5) / 9;
}

export function celsiusParaFahrenheit(celsius: number): string {
  return (celsius * 9) / 5 + 32;
}