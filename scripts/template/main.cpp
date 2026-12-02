#include "main.hpp"

#include <iostream>

#include <cpptools/platform/sane_windows.h>
#include <cpptools/utility/string.hpp>

int main(int argc, char** argv)
{
	#ifdef _WIN32
		SetConsoleOutputCP(65001);
	#endif
    
    std::cout << "Problem n°" << ProblemNumber << ": solving..." << std::endl;

    std::string input = tools::from_file("resources/01-input.txt");
    long long solution1 = solvePart1(input);
    long long solution2 = solvePart2(input);

    std::cout << "Solution (part 1): " << solution1 << std::endl;
    std::cout << "Solution (part 2): " << solution2 << std::endl;

    return 0;
}

/// @see https://adventofcode.com/2026/day/YYYY
long long solvePart1(std::string input)
{
    long long result = 0;
    
    return result;
}

long long solvePart2(std::string input)
{
    long long result = 0;
    
    return result;
}
