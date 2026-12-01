
#include "nestris_x86.hpp"

int main(const int argc, const char** argv)
{
    nestris_x86::NestrisX86 nestetris{};

    // 400x225 logical resolution:
    // 72 pixels of black space on each side,
    // 256 pixels for the original NES game.
  if (nestetris.Construct(400, 225, 4, 4, true, true))
    {
        nestetris.Start();
    }

    return 0;
}
