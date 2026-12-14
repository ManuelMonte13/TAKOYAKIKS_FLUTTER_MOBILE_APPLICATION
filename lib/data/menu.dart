import '../models/product.dart';

const products = <Product>[
  Product('4 pcs Veggie w/ Octobits', 'Takoyaki', 'Four pieces • bestseller',
      65, '🐙'),
  Product('4 pcs Veggie w/ Cheese', 'Takoyaki', 'Four pieces', 60, '🧀'),
  Product('4 pcs Bacon and Cheese', 'Takoyaki', 'Four pieces', 65, '🥓'),
  Product('4 pcs Wagyu', 'Takoyaki', 'Four pieces', 80, '🐙'),
  Product('4 pcs Baby Octopus w/ Veggie', 'Takoyaki', 'Authentic takoyaki', 180,
      '🐙'),
  Product('8 pcs Baby Octopus', 'Takoyaki', 'Authentic takoyaki', 360, '🐙'),
  Product(
      '16 pcs Baby Octopus w/ Veggie', 'Takoyaki', 'Sharing size', 650, '🐙'),
  Product('8 pcs Veggie Platter', 'Takoyaki', 'Platter', 130, '🍡'),
  Product('12 pcs Veggie Platter', 'Takoyaki', 'Platter', 195, '🍡'),
  Product('16 pcs Veggie Platter', 'Takoyaki', 'Platter', 255, '🍡'),
  Product('20 pcs Veggie Platter', 'Takoyaki', 'Platter', 320, '🍡'),
  Product('8 pcs Cheese Platter', 'Takoyaki', 'Platter', 120, '🧀'),
  Product('12 pcs Cheese Platter', 'Takoyaki', 'Platter', 180, '🧀'),
  Product('16 pcs Cheese Platter', 'Takoyaki', 'Platter', 240, '🧀'),
  Product('20 pcs Cheese Platter', 'Takoyaki', 'Platter', 300, '🧀'),
  Product(
      '50 pcs Veggie w/ Octobits Bilao', 'Takoyaki', 'Party bilao', 750, '🎉'),
  Product(
      '50 pcs Veggie w/ Cheese Bilao', 'Takoyaki', 'Party bilao', 750, '🎉'),
  Product('Mixed Bilao (25 Cheese + 25 Octobits)', 'Takoyaki', 'Party bilao',
      725, '🎉'),
  Product('Mixed Platter (8 Veggie + 8 Cheese)', 'Takoyaki', 'Sharing platter',
      240, '🍡'),
  Product('Cheese Mozzarella 10 Yen Waffle', '10 Yen Waffle',
      'Japanese-inspired waffle', 89, '🧇'),
  Product('Cream Cheese Mozzarella Waffle', '10 Yen Waffle',
      'Cream cheese filling', 99, '🧇'),
  Product('3 Cheese Mozzarella Waffle', '10 Yen Waffle', 'Three-cheese filling',
      99, '🧇'),
  Product('Nutella Mozzarella Waffle', '10 Yen Waffle',
      'Chocolate hazelnut filling', 99, '🧇'),
  Product('Oreo Mozzarella Waffle', '10 Yen Waffle', 'Oreo filling', 99, '🧇'),
  Product(
      'Bacon Mozzarella Waffle', '10 Yen Waffle', 'Bacon and cheese', 99, '🥓'),
  Product('Regular Fried Noodles w/ 2 pcs Siomai', 'Fried Noodles',
      'Regular serving', 60, '🍜'),
  Product('Jumbo Fried Noodles w/ 4 pcs Siomai', 'Fried Noodles',
      'Jumbo serving', 110, '🍜'),
  Product('Japanese Siomai', 'Siomai', 'Per serving', 50, '🥟'),
  Product('Pork Siomai', 'Siomai', 'Per serving', 50, '🥟'),
  Product("Shark's Fin Siomai", 'Siomai', 'Per serving', 50, '🥟'),
];
const addOns = {
  'Extra sauce': 10.0,
  'Extra cheese': 15.0,
  'Extra bonito flakes': 10.0,
  'Extra siomai (2 pcs)': 25.0
};
