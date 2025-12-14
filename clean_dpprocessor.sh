#!/bin/bash
set -e

cd "$(dirname "$0")"

# Supprimer les imports dpprocessor
find src/main/java -name "*.java" -exec sed -i '/^import fr\.univartois\.dpprocessor\./d' {} \;

# Supprimer toutes les annotations de design pattern (ligne entière)
find src/main/java -name "*.java" -exec sed -i '/@StrategyDesignPattern/d' {} \;
find src/main/java -name "*.java" -exec sed -i '/@StrategyParticipant/d' {} \;
find src/main/java -name "*.java" -exec sed -i '/@StateDesignPattern/d' {} \;
find src/main/java -name "*.java" -exec sed -i '/@StateParticipant/d' {} \;
find src/main/java -name "*.java" -exec sed -i '/@SingletonDesignPattern/d' {} \;
find src/main/java -name "*.java" -exec sed -i '/@Instance/d' {} \;

echo "Nettoyage dpprocessor terminé."
