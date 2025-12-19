import 'package:flutter/material.dart';
typedef OnPressed=void Function()?;
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.headline, this.onPressed});

  final String headline;
  final OnPressed onPressed;
  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(headline,style: Theme.of(context).textTheme.titleSmall,),
        TextButton(onPressed:onPressed,
            child: Text("See all",style: Theme.of(context).textTheme.bodySmall,))


      ],
    );
  }
}
