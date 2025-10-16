// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:fake_store_lyqx/features/cart/data/datasources/cart_remote_datasource.dart'
    as _i89;
import 'package:fake_store_lyqx/features/cart/data/repositories/cart_repository_impl.dart'
    as _i348;
import 'package:fake_store_lyqx/features/cart/domain/usecases/create_cart.dart'
    as _i948;
import 'package:fake_store_lyqx/features/cart/domain/usecases/delete_cart.dart'
    as _i696;
import 'package:fake_store_lyqx/features/cart/domain/usecases/get_cart_by_user.dart'
    as _i1033;
import 'package:fake_store_lyqx/features/cart/domain/usecases/update_cart.dart'
    as _i745;
import 'package:fake_store_lyqx/features/cart/presentation/bloc/cart_bloc.dart'
    as _i938;
import 'package:fake_store_lyqx/features/home/data/datasources/remote_datasource.dart'
    as _i908;
import 'package:fake_store_lyqx/features/home/data/repositories/product_repository_impl.dart'
    as _i768;
import 'package:fake_store_lyqx/features/home/domain/usecases/get_all_product.dart'
    as _i983;
import 'package:fake_store_lyqx/features/home/domain/usecases/get_products_by_id.dart'
    as _i232;
import 'package:fake_store_lyqx/features/home/presentation/bloc/product_bloc.dart'
    as _i289;
import 'package:fake_store_lyqx/injection_module.dart' as _i1071;
import 'package:fake_store_lyqx/lyqx_core.dart' as _i755;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i755.ApiClient>(() => registerModule.apiClient);
    gh.lazySingleton<_i908.RemoteDataSource>(
      () => registerModule.remoteDataSource,
    );
    gh.lazySingleton<_i768.ProductRepositoryImpl>(
      () => registerModule.productRepository,
    );
    gh.lazySingleton<_i983.GetAllProducts>(() => registerModule.getAllProducts);
    gh.lazySingleton<_i232.GetProductsById>(
      () => registerModule.getProductsById,
    );
    gh.lazySingleton<_i1033.GetCartByUser>(() => registerModule.getCartByUser);
    gh.lazySingleton<_i948.CreateCart>(() => registerModule.createCart);
    gh.lazySingleton<_i745.UpdateCart>(() => registerModule.updateCart);
    gh.lazySingleton<_i696.DeleteCart>(() => registerModule.deleteCart);
    gh.lazySingleton<_i89.CartRemoteDataSource>(
      () => registerModule.cartRemote,
    );
    gh.lazySingleton<_i348.CartRepositoryImpl>(
      () => registerModule.cartRepository,
    );
    gh.factory<_i938.CartBloc>(
      () => registerModule.cartBloc(
        gh<_i1033.GetCartByUser>(),
        gh<_i948.CreateCart>(),
        gh<_i745.UpdateCart>(),
        gh<_i696.DeleteCart>(),
        gh<_i232.GetProductsById>(),
      ),
    );
    gh.factory<_i289.ProductBloc>(
      () => registerModule.productBloc(
        gh<_i983.GetAllProducts>(),
        gh<_i232.GetProductsById>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i1071.RegisterModule {}
