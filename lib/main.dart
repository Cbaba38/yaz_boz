
import 'package:flutter/material.dart';

void main() {
  runApp(const YazBozApp());
}

class YazBozApp extends StatelessWidget {
  const YazBozApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yaz Boz',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const AnaEkran(),
    );
  }
}

class AnaEkran extends StatelessWidget {
  const AnaEkran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.edit_note,
                  size: 75,
                  color: Color(0xFF2878C8),
                ),
                const SizedBox(height: 12),
                const Text(
                  'YAZ BOZ',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Hangi oyunu oynayacaksınız?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 45),
                SizedBox(
                  width: double.infinity,
                  height: 85,
                  child: ElevatedButton(
                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const OyuncuEkrani(),
    ),
  );
},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2878C8),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      '101',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 85,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF27865B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      '81',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class OyuncuEkrani extends StatefulWidget {
  const OyuncuEkrani({super.key});

  @override
  State<OyuncuEkrani> createState() => _OyuncuEkraniState();
}
class _OyuncuEkraniState extends State<OyuncuEkrani> {
  final List<TextEditingController> oyuncular =
      List.generate(4, (index) => TextEditingController());
late List<List<TextEditingController>> puanlar;
@override
void initState() {
  super.initState();
  puanlar = List.generate(
    11,
    (_) => List.generate(
      4,
      (_) => TextEditingController(),
    ),
  );
}
  @override
  void dispose() {
    for (final oyuncu in oyuncular) {
      oyuncu.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('101 - Oyuncular'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Oyuncu isimlerini girin',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            for (int i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: TextField(
                  controller: oyuncular[i],
                  decoration: InputDecoration(
                    labelText: 'Oyuncu ${i + 1}',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
  
onPressed: () {
  final isimler = oyuncular
      .map((oyuncu) => oyuncu.text.trim())
      .toList();

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PuanTablosu(
        oyuncuIsimleri: isimler,
        puanlar: puanlar,
      ),
    ),
  );
},

                child: const Text('DEVAM ET'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PuanTablosu extends StatefulWidget {
  final List<String> oyuncuIsimleri;
final List<List<TextEditingController>> puanlar;
  const PuanTablosu({
    super.key,
    required this.oyuncuIsimleri,
    required this.puanlar,
  });

  @override
  State<PuanTablosu> createState() => _PuanTablosuState();
}

class _PuanTablosuState extends State<PuanTablosu> {
 
  List<List<TextEditingController>> get puanlar => widget.puanlar;
int aktifEl = 0;
  int toplam(int oyuncu) {
    return puanlar.fold(
      0,
      (sum, el) =>
          sum + (int.tryParse(el[oyuncu].text) ?? 0),
    );
  }

  @override
  @override
void dispose() {
  super.dispose();
}

  @override
 Widget build(BuildContext context) {
  final double oyuncuSutunGenisligi =
      (MediaQuery.of(context).size.width - 100) / 4;

  return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text('101 - Puan Tablosu'),
      ),
      body: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowHeight: 110,
            dataRowMinHeight: 40,
            dataRowMaxHeight: 40,
            columnSpacing: 2,
horizontalMargin: 4,
            columns: [
              DataColumn(
  label: SizedBox(
    width: 28,
    child: Text('El'),
  ),
),
              for (int i = 0; i < 4; i++)
               
DataColumn(
  label: SizedBox(
  width: oyuncuSutunGenisligi,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.oyuncuIsimleri[i],
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 32,
                child: ElevatedButton(
                onPressed: () {
  setState(() {
    final mevcut =
        int.tryParse(puanlar[aktifEl][i].text) ?? 0;
    puanlar[aktifEl][i].text =
        (mevcut + 101).toString();
  });
},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: FittedBox(
  fit: BoxFit.scaleDown,
  child: const Text(
    '+101',
    style: TextStyle(fontSize: 12),
  ),
),
        
                ),
              ),
            ),
            const SizedBox(width: 3),
            Expanded(
              child: SizedBox(
                height: 32,
   child: ElevatedButton(
                onPressed: () {
  setState(() {
    final mevcut =
        int.tryParse(puanlar[aktifEl][i].text) ?? 0;
    puanlar[aktifEl][i].text =
        (mevcut + 200).toString();
  });
},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: FittedBox(
  fit: BoxFit.scaleDown,
  child: const Text(
    '+200',
    style: TextStyle(fontSize: 12),
  ),
),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 3),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: ElevatedButton(
                
onPressed: () {
  final kontrolcu = TextEditingController();

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Puan ekle'),
      content: TextField(
        controller: kontrolcu,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          hintText: 'Eklenecek puanı yaz',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('İptal'),
        ),
        TextButton(
          onPressed: () {
            final eklenecek =
                int.tryParse(kontrolcu.text);

            if (eklenecek != null) {
              setState(() {
                final mevcut =
                    int.tryParse(puanlar[aktifEl][i].text) ?? 0;

                puanlar[aktifEl][i].text =
                    (mevcut + eklenecek).toString();
              });
            }

            Navigator.pop(dialogContext);
          },
          child: const Text('Ekle'),
        ),
      ],
    ),
  ).then((_) => kontrolcu.dispose());
},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    '+',
                    style: TextStyle(fontSize: 8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 3),
            Expanded(
              child: SizedBox(
                height: 30,
                child: ElevatedButton(
                 onPressed: () {
  setState(() {
    final mevcut =
        int.tryParse(puanlar[aktifEl][i].text) ?? 0;
    puanlar[aktifEl][i].text =
        (mevcut - 100).toString();
  });
},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    '-',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  ),
),

            ],
            rows: [
              for (int el = 0; el < 11; el++)
               DataRow(
  color: WidgetStateProperty.all(
    aktifEl == el
        ? Colors.lightBlue.withValues(alpha: 0.15)
        : Colors.transparent,
  ),
                  cells: [
                   DataCell(
  SizedBox(
    width: 25,
    child: Text('${el + 1}'),
  ),
),
                    for (int oyuncu = 0; oyuncu < 4; oyuncu++)
                      DataCell(
                        SizedBox(
                          width: oyuncuSutunGenisligi,
                          child: TextField(
                            controller: puanlar[el][oyuncu],
                            
                            keyboardType:
                                const TextInputType.numberWithOptions(
                              signed: true,
                            ),
                            textAlign: TextAlign.center,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                       vertical: 0,
                                       horizontal: 1,
),
                            ),onTap: () {
  setState(() {
    aktifEl = el;
  });
},
                            onChanged: (_) {
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              DataRow(
                color: WidgetStateProperty.all(
                  Colors.deepPurple.withValues(alpha: 0.08),
                ),
                cells: [
                  const DataCell(
                    Text(
                      'TOPLAM',
                      style: TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 14,
),
                    ),
                  ),
                  for (int oyuncu = 0; oyuncu < 4; oyuncu++)
                    DataCell(
  SizedBox(
    width: oyuncuSutunGenisligi,
    child: Align(
      alignment: Alignment.centerRight,
      child: Text(
       '${toplam(oyuncu)}',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
),
    
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
