.class public final Llf/o;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# static fields
.field public static final e:Llf/o;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Llf/o;

    invoke-direct {v0}, Llf/o;-><init>()V

    sput-object v0, Llf/o;->e:Llf/o;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
