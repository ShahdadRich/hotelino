import 'package:flutter/material.dart';

class TermsWidget extends StatefulWidget {
  static final GlobalKey<_TermsWidgetState> termskey =
      GlobalKey<_TermsWidgetState>();
  TermsWidget({Key? key}) : super(key: termskey);

  @override
  State<TermsWidget> createState() => _TermsWidgetState();
}

class _TermsWidgetState extends State<TermsWidget> {
  bool isChecked = false;
  resretCheckBox() {
    setState(() {
      isChecked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            _showTermDialog(context);
          },
          child: RichText(
            text: TextSpan(
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade700),
              children: [
                const TextSpan(text: 'قوانین برنامه '),
                TextSpan(
                  text: 'هتلینو',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const TextSpan(text: ' را خوانده و آنهارا میپذیرم'),
              ],
            ),
          ),
        ),
        Checkbox(
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value ?? false;
            });
          },
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          activeColor: Theme.of(context).colorScheme.primary,
          visualDensity: const VisualDensity(horizontal: -4),
        ),
      ],
    );
  }

  void _showTermDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'قوانین برنامه هتلینو',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'هتلینو یکی از برنامه‌های معتبر از دوره‌ی یاقوت فلاتر است که توسط پیج دانیجت و با '
                'تدریس امیرحسین محمدی طراحی و توسعه یافته است. این برنامه به شما این امکان را می‌دهد '
                'تا به راحتی هتل‌های مختلف را در کشورهای گوناگون جستجو کرده و رزرو کنید.\n\n'
                'شما قادر خواهید بود پروفایل شخصی خود را ایجاد کنید و هتل‌هایی که به نیازهای شما '
                'نزدیک‌تر هستند را پیدا کنید. توجه داشته باشید که هتل‌های رزرو شده قابل لغو نبوده و '
                'پس از انجام رزرو، تغییرات در این زمینه امکان‌پذیر نمی‌باشد.\n\n'
                'قیمت‌های هتل‌ها به صورت مقطوع اعلام شده‌اند و هیچ‌گونه تغییر قیمتی پس از رزرو '
                'نخواهید داشت. همچنین، اطلاعات هتل‌ها به دقت بررسی و به‌روزرسانی می‌شوند تا شما '
                'تجربه‌ای رضایت‌بخش از اقامت خود داشته باشید.',
                textAlign: TextAlign.justify,
                textDirection: TextDirection.rtl,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      },
    );
  }
}
