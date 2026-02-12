// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionState {

 List<Transaction> get transactions; TransactionFilter get filter; int get balance; bool get isLoading; String? get error; DateTime? get dateRangeStart; DateTime? get dateRangeEnd;
/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionStateCopyWith<TransactionState> get copyWith => _$TransactionStateCopyWithImpl<TransactionState>(this as TransactionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionState&&const DeepCollectionEquality().equals(other.transactions, transactions)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.dateRangeStart, dateRangeStart) || other.dateRangeStart == dateRangeStart)&&(identical(other.dateRangeEnd, dateRangeEnd) || other.dateRangeEnd == dateRangeEnd));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(transactions),filter,balance,isLoading,error,dateRangeStart,dateRangeEnd);

@override
String toString() {
  return 'TransactionState(transactions: $transactions, filter: $filter, balance: $balance, isLoading: $isLoading, error: $error, dateRangeStart: $dateRangeStart, dateRangeEnd: $dateRangeEnd)';
}


}

/// @nodoc
abstract mixin class $TransactionStateCopyWith<$Res>  {
  factory $TransactionStateCopyWith(TransactionState value, $Res Function(TransactionState) _then) = _$TransactionStateCopyWithImpl;
@useResult
$Res call({
 List<Transaction> transactions, TransactionFilter filter, int balance, bool isLoading, String? error, DateTime? dateRangeStart, DateTime? dateRangeEnd
});




}
/// @nodoc
class _$TransactionStateCopyWithImpl<$Res>
    implements $TransactionStateCopyWith<$Res> {
  _$TransactionStateCopyWithImpl(this._self, this._then);

  final TransactionState _self;
  final $Res Function(TransactionState) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactions = null,Object? filter = null,Object? balance = null,Object? isLoading = null,Object? error = freezed,Object? dateRangeStart = freezed,Object? dateRangeEnd = freezed,}) {
  return _then(_self.copyWith(
transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,dateRangeStart: freezed == dateRangeStart ? _self.dateRangeStart : dateRangeStart // ignore: cast_nullable_to_non_nullable
as DateTime?,dateRangeEnd: freezed == dateRangeEnd ? _self.dateRangeEnd : dateRangeEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionState].
extension TransactionStatePatterns on TransactionState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Transaction> transactions,  TransactionFilter filter,  int balance,  bool isLoading,  String? error,  DateTime? dateRangeStart,  DateTime? dateRangeEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionState() when $default != null:
return $default(_that.transactions,_that.filter,_that.balance,_that.isLoading,_that.error,_that.dateRangeStart,_that.dateRangeEnd);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Transaction> transactions,  TransactionFilter filter,  int balance,  bool isLoading,  String? error,  DateTime? dateRangeStart,  DateTime? dateRangeEnd)  $default,) {final _that = this;
switch (_that) {
case _TransactionState():
return $default(_that.transactions,_that.filter,_that.balance,_that.isLoading,_that.error,_that.dateRangeStart,_that.dateRangeEnd);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Transaction> transactions,  TransactionFilter filter,  int balance,  bool isLoading,  String? error,  DateTime? dateRangeStart,  DateTime? dateRangeEnd)?  $default,) {final _that = this;
switch (_that) {
case _TransactionState() when $default != null:
return $default(_that.transactions,_that.filter,_that.balance,_that.isLoading,_that.error,_that.dateRangeStart,_that.dateRangeEnd);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionState extends TransactionState {
  const _TransactionState({final  List<Transaction> transactions = const [], this.filter = TransactionFilter.all, this.balance = 0, this.isLoading = false, this.error, this.dateRangeStart, this.dateRangeEnd}): _transactions = transactions,super._();
  

 final  List<Transaction> _transactions;
@override@JsonKey() List<Transaction> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

@override@JsonKey() final  TransactionFilter filter;
@override@JsonKey() final  int balance;
@override@JsonKey() final  bool isLoading;
@override final  String? error;
@override final  DateTime? dateRangeStart;
@override final  DateTime? dateRangeEnd;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionStateCopyWith<_TransactionState> get copyWith => __$TransactionStateCopyWithImpl<_TransactionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionState&&const DeepCollectionEquality().equals(other._transactions, _transactions)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.dateRangeStart, dateRangeStart) || other.dateRangeStart == dateRangeStart)&&(identical(other.dateRangeEnd, dateRangeEnd) || other.dateRangeEnd == dateRangeEnd));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions),filter,balance,isLoading,error,dateRangeStart,dateRangeEnd);

@override
String toString() {
  return 'TransactionState(transactions: $transactions, filter: $filter, balance: $balance, isLoading: $isLoading, error: $error, dateRangeStart: $dateRangeStart, dateRangeEnd: $dateRangeEnd)';
}


}

/// @nodoc
abstract mixin class _$TransactionStateCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory _$TransactionStateCopyWith(_TransactionState value, $Res Function(_TransactionState) _then) = __$TransactionStateCopyWithImpl;
@override @useResult
$Res call({
 List<Transaction> transactions, TransactionFilter filter, int balance, bool isLoading, String? error, DateTime? dateRangeStart, DateTime? dateRangeEnd
});




}
/// @nodoc
class __$TransactionStateCopyWithImpl<$Res>
    implements _$TransactionStateCopyWith<$Res> {
  __$TransactionStateCopyWithImpl(this._self, this._then);

  final _TransactionState _self;
  final $Res Function(_TransactionState) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactions = null,Object? filter = null,Object? balance = null,Object? isLoading = null,Object? error = freezed,Object? dateRangeStart = freezed,Object? dateRangeEnd = freezed,}) {
  return _then(_TransactionState(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,dateRangeStart: freezed == dateRangeStart ? _self.dateRangeStart : dateRangeStart // ignore: cast_nullable_to_non_nullable
as DateTime?,dateRangeEnd: freezed == dateRangeEnd ? _self.dateRangeEnd : dateRangeEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
