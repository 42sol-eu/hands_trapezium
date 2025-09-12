set -e 
_a7d/activate_venv.sh

uv version --bump patch
uv build 

VERSION=$(uv version --short)
echo "Built version: $VERSION"
cp "dist/hands_trapezium-$VERSION-py3-none-any.whl" "../fists_bemu-pfz/tests/"
cd "../fists_bemu-pfz/tests/"
uv add "hands_trapezium-$VERSION-py3-none-any.whl"
cd "../../hands_trapezium"