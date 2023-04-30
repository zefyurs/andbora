import 'dart:io';

import 'package:andbora/components/dory_constants.dart';
import 'package:andbora/components/dory_page_route.dart';
import 'package:andbora/components/dory_wigets.dart';
import 'package:andbora/page/add_medicine/add_alarm_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'components/add_page_widget.dart';

class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final _nameController = TextEditingController();
  File? _medicineImage;
  // * 카메라에서 가져온 이미지

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CloseButton(),
      ),
      body: SingleChildScrollView(
        child: AddPageBody(children: [
          Text("어떤 약이예요?", style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: largeSpace),
          // * 약 이미지 넣는 버튼
          Center(
            child: MedicineImageButton(
              changeImageFile: (File? value) {
                _medicineImage = value;
              },
            ),
          ),
          const SizedBox(height: largeSpace + regularSpace),
          Text("약이름", style: Theme.of(context).textTheme.titleMedium),
          TextFormField(
            controller: _nameController,
            maxLength: 20,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(hintText: "약 이름을 입력해주세요", contentPadding: textFieldContentPadding),
            // * 약 이름이 입력되면, 다음 버튼 활성화
            // * 이 기능이 없으면 입력창을 완료하지 않고 닫으면 아래 다음버튼이 비활성화됨
            onChanged: (_) {
              setState(() {});
            },
          ),
        ]),
      ),
      bottomNavigationBar: BottomSubmitButton(
        onPressed: _nameController.text.isEmpty ? null : _onAddAlarmPage,
        text: "다음",
      ),
    );
  }

  void _onAddAlarmPage() {
    Navigator.push(
        context,
        FadePageRoute(
            page: AddAlarmPage(
          medicineImage: _medicineImage,
          medicineName: _nameController.text,
        )));
  }
}

// * 약 이미지 넣는 버튼
class MedicineImageButton extends StatefulWidget {
  const MedicineImageButton({super.key, required this.changeImageFile});

  // * 카메라에서 가져온 이미지를 다른 페이지에서 사용하기 위해
  final ValueChanged<File?> changeImageFile;

  @override
  State<MedicineImageButton> createState() => _MedicineImageButtonState();
}

class _MedicineImageButtonState extends State<MedicineImageButton> {
  File? _pickedImage;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 40,
      // * 이미지가 없을 경우, 카메라 아이콘을 보여줌
      child: CupertinoButton(
          onPressed: _showButtomSheet,
          padding: _pickedImage == null ? null : EdgeInsets.zero,
          child: _pickedImage == null
              ? const Icon(
                  CupertinoIcons.photo_camera_solid,
                  size: 30,
                )
              : CircleAvatar(
                  // * 이미지가 있을 경우, 이미지를 보여줌
                  foregroundImage: FileImage(_pickedImage!),
                  radius: 35,
                )),
    );
  }

  void _showButtomSheet() {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return PickImageBottomSheet(
            onPressedCamera: () => _onPressed(ImageSource.camera),
            onPressedGallery: () => _onPressed(ImageSource.gallery),
          );
        });
    // * 카메라에서 사진을 가져오기
  }

  void _onPressed(ImageSource source) {
    ImagePicker().pickImage(source: source).then((imgFile) {
      if (imgFile != null) {
        setState(() {
          _pickedImage = File(imgFile.path);
          // * 카메라에서 가져온 이미지를 다른 페이지에서 사용하기 위해
          widget.changeImageFile(_pickedImage);
        });
      }
      Navigator.maybePop(context);
    }).onError((error, stackTrace) {
      Navigator.pop(context);
      showPermissonDenied(context, permisson: '카메라 및 갤러리 접근');
    });
  }
}

// * 코드정리
// * 카메라에서 가져온 이미지를 보여주는 위젯
// * SetState는 외부에서 해줘야하기 때문에 VoidCallback으로 받아서 처리
class PickImageBottomSheet extends StatelessWidget {
  const PickImageBottomSheet({super.key, required this.onPressedCamera, required this.onPressedGallery});

  final VoidCallback onPressedCamera;
  final VoidCallback onPressedGallery;

  @override
  Widget build(BuildContext context) {
    return BottomSheetBody(children: [
      TextButton(
        onPressed: onPressedCamera,
        child: const Text('카메라로 촬영', style: TextStyle(fontSize: 16)),
      ),
      TextButton(
        onPressed: onPressedGallery,
        child: const Text('앨범에서 가져오기', style: TextStyle(fontSize: 16)),
      ),
    ]);
  }
}
