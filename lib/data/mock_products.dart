import 'package:hoho_skin/models/product_model.dart';

String _photo(String id) => 'https://images.unsplash.com/photo-$id?w=800&q=80';

final heroImages = [
  _photo('1515377905703-c4788e51af15'),
  _photo('1596755389378-c31d21fd1273'),
  _photo('1570194065650-d99fb4bedf0a'),
];

const categories = ['Cleansers', 'Moisturizers', 'Serums', 'Sunscreens', 'Face Masks'];

const _a = '1556228720-195a672e8a03';
const _b = '1556228578-0d85b1a4d571';
const _c = '1620916566398-39f1143ab7be';
const _d = '1608248543803-ba4f8c70ae0b';
const _e = '1598440947619-2c35fc9aa908';
const _f = '1571781926291-c477ebfd024b';

Product _p(String id, String name, String category, double price, double rating,
        String photo, String description, String ingredients, String benefits) =>
    Product(
        id: id, name: name, category: category, price: price, rating: rating,
        image: _photo(photo), description: description,
        ingredients: ingredients, benefits: benefits);

final products = <Product>[
  _p('1', 'Green Tea Gel Cleanser', 'Cleansers', 28, 4.8, _a, 'A fresh gel that lifts away the day without tightness.', 'Green tea, glycerin, aloe leaf juice', 'Cleanses gently and refreshes'),
  _p('2', 'Oat Milk Cream Cleanser', 'Cleansers', 30, 4.7, _f, 'A soft, low-foam wash for dry or delicate skin.', 'Colloidal oat, squalane, glycerin', 'Comforts and keeps skin supple'),
  _p('3', 'Ceramide Cloud Cream', 'Moisturizers', 44, 4.9, _b, 'A cushiony daily cream that seals in moisture.', 'Ceramides, shea butter, panthenol', 'Supports the skin barrier'),
  _p('4', 'Aloe Water Gel', 'Moisturizers', 36, 4.6, _e, 'Weightless hydration for warm days and oily skin.', 'Aloe, hyaluronic acid, cucumber', 'Hydrates without heaviness'),
  _p('5', 'Niacinamide Clarity Serum', 'Serums', 38, 4.8, _c, 'A light serum for a more even-looking complexion.', '5% niacinamide, zinc PCA, licorice root', 'Refines the look of pores'),
  _p('6', 'Hyaluronic Dew Serum', 'Serums', 42, 4.9, _d, 'Layered hydration for a plump, dewy finish.', 'Hyaluronic acid, panthenol, rose water', 'Plumps and softens'),
  _p('7', 'Daily Veil SPF 50', 'Sunscreens', 34, 4.7, _e, 'A sheer broad-spectrum lotion for every morning.', 'UV filters, vitamin E, green tea', 'Protects against UVA and UVB'),
  _p('8', 'Mineral Shield SPF 30', 'Sunscreens', 32, 4.5, _a, 'A mineral formula with a soft natural finish.', 'Zinc oxide, squalane, chamomile', 'Gentle daily sun protection'),
  _p('9', 'Matcha Clay Mask', 'Face Masks', 29, 4.6, _f, 'A ten-minute weekly reset for congested skin.', 'Kaolin clay, matcha, jojoba oil', 'Absorbs excess oil'),
  _p('10', 'Overnight Botanical Mask', 'Face Masks', 46, 4.8, _b, 'A rich leave-on mask for rested-looking mornings.', 'Squalane, centella, evening primrose oil', 'Replenishes overnight'),
];
