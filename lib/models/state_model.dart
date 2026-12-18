import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritCubit extends Cubit<Set<String>> {
  FavoritCubit() : super(const {});
  void toggle(String nama) {
    final next = Set<String>.from(state);
    next.contains(nama) ? next.remove(nama) : next.add(nama);
    emit(Set.unmodifiable(next));
  }
}

class PengajuanCubit extends Cubit<List<String>> {
  PengajuanCubit() : super(const []);
  int get totalPengajuan => state.length;
  void tambah(String nama) => emit(List.unmodifiable([...state, nama]));

  int kirimSemua() {
    final jumlah = state.length;
    if (jumlah > 0) emit(const []);
    return jumlah;
  }
}
