import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class imagepickerController extends GetxController {
  RxString imagePath = ''.obs;
  RxString errorMessage = ''.obs;
  Future pickImage() async {
    try {
      final ImagePicker _picker = ImagePicker();
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        imagePath.value = image.path;
        errorMessage.value = '';
        print(image.path);
      } else {
        imagePath.value = '';
        errorMessage.value = 'No image selected';
        print('No image selected');
      }
    } catch (e) {
      errorMessage.value = 'Error picking image: $e';
      imagePath.value = '';
      print('Error: $e');
    }
  }
}
