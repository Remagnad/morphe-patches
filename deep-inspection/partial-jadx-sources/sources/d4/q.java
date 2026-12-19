package d4;

/* JADX INFO: loaded from: classes.dex */
public final class q extends fe.g {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ n4.b f8317l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ fe.g f8318m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ f4.b f8319n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(n4.b bVar, fe.g gVar, f4.b bVar2) {
        super(10);
        this.f8317l = bVar;
        this.f8318m = gVar;
        this.f8319n = bVar2;
    }

    @Override // fe.g
    public final Object e(n4.b bVar) {
        float f10 = bVar.f18047a;
        float f11 = bVar.f18048b;
        String str = ((f4.b) bVar.f18049c).f10308a;
        String str2 = ((f4.b) bVar.f18050d).f10308a;
        float f12 = bVar.f18051e;
        float f13 = bVar.f18052f;
        float f14 = bVar.f18053g;
        n4.b bVar2 = this.f8317l;
        bVar2.f18047a = f10;
        bVar2.f18048b = f11;
        bVar2.f18049c = str;
        bVar2.f18050d = str2;
        bVar2.f18051e = f12;
        bVar2.f18052f = f13;
        bVar2.f18053g = f14;
        String str3 = (String) this.f8318m.e(bVar2);
        f4.b bVar3 = (f4.b) (bVar.f18052f == 1.0f ? bVar.f18050d : bVar.f18049c);
        String str4 = bVar3.f10309b;
        float f15 = bVar3.f10310c;
        int i6 = bVar3.f10311d;
        int i10 = bVar3.f10312e;
        float f16 = bVar3.f10313f;
        float f17 = bVar3.f10314g;
        int i11 = bVar3.f10315h;
        int i12 = bVar3.f10316i;
        float f18 = bVar3.f10317j;
        boolean z2 = bVar3.f10318k;
        f4.b bVar4 = this.f8319n;
        bVar4.f10308a = str3;
        bVar4.f10309b = str4;
        bVar4.f10310c = f15;
        bVar4.f10311d = i6;
        bVar4.f10312e = i10;
        bVar4.f10313f = f16;
        bVar4.f10314g = f17;
        bVar4.f10315h = i11;
        bVar4.f10316i = i12;
        bVar4.f10317j = f18;
        bVar4.f10318k = z2;
        return bVar4;
    }
}
