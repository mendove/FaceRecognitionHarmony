import { MMKV } from '@tencent/mmkv';

type MMKVValue = string | number | boolean | object | null | undefined;

class MMKVHelper {
  private kv?: MMKV;

  private getInstance(): MMKV {
    if (!this.kv) {
      this.kv = MMKV.defaultMMKV();
    }
    return this.kv;
  }

  put(key: string, value: MMKVValue): void {
    let kv = this.getInstance();
    if (value === null || value === undefined) {
      kv.removeValueForKey(key);
      return;
    }

    switch (typeof value) {
      case 'string':
        kv.encodeString(key, value);
        return;
      case 'number':
        kv.encodeDouble(key, value);
        return;
      case 'boolean':
        kv.encodeBool(key, value);
        return;
      case 'object':
        kv.encodeString(key, JSON.stringify(value));
        return;
      default:
        throw new Error(`Unsupported MMKV value type for key: ${key}`);
    }
  }

  getString(key: string, defaultValue: string = ''): string {
    return this.getInstance().decodeString(key) ?? defaultValue;
  }

  getNumber(key: string, defaultValue: number = 0): number {
    let value = this.getInstance().decodeDouble(key);
    return value === undefined ? defaultValue : value;
  }

  getBoolean(key: string, defaultValue: boolean = false): boolean {
    let value = this.getInstance().decodeBool(key);
    return value === undefined ? defaultValue : value;
  }

  getObject<T>(key: string, defaultValue: T): T {
    let value = this.getInstance().decodeString(key);
    if (!value) {
      return defaultValue;
    }

    try {
      return JSON.parse(value) as T;
    } catch (_) {
      return defaultValue;
    }
  }

  contains(key: string): boolean {
    return this.getInstance().containsKey(key);
  }

  remove(key: string): void {
    this.getInstance().removeValueForKey(key);
  }

  clear(): void {
    this.getInstance().clearAll();
  }

  getAllKeys(): Array<string> {
    return this.getInstance().allKeys();
  }
}

const preferencesHelper = new MMKVHelper();
export default preferencesHelper;
