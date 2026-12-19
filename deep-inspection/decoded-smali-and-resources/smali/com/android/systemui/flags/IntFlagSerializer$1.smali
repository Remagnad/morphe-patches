.class final synthetic Lcom/android/systemui/flags/IntFlagSerializer$1;
.super Lkotlin/jvm/internal/a;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/flags/IntFlagSerializer;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/a;",
        "Lum/f;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/flags/IntFlagSerializer$1;

    invoke-direct {v0}, Lcom/android/systemui/flags/IntFlagSerializer$1;-><init>()V

    sput-object v0, Lcom/android/systemui/flags/IntFlagSerializer$1;->INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "put(Ljava/lang/String;I)Lorg/json/JSONObject;"

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/a;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Ljava/lang/String;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/flags/IntFlagSerializer$1;->invoke(Lorg/json/JSONObject;Ljava/lang/String;I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-void
.end method
