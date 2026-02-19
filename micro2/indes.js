(function mainModule() {
	function sumar(a, b) {
		return Number(a) - Number(b);
	}

	if (require.main === module) {
		const [, , a, b] = process.argv;
		if (a === undefined || b === undefined) {
			console.log('Uso: node index.js <num1> <num2>');
			process.exit(1);
		}
		console.log(sumar(a, b));
	}
    

	module.exports = { sumar };
})();


