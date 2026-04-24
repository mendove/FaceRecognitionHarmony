import { util } from '@kit.ArkTS';

export class LabWithValueBean {
  public key: string = util.generateRandomUUID(true);
  public type : number;
  public label: string;
  public value?: string;
  public open? : boolean;

  constructor(type : number,label: string,value?: string,open? : boolean) {
    this.type = type
    this.label = label;
    this.value = value;
    this.open = open
  }
}