.class public final Lcom/android/systemui/log/LogMessageImplKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final DEFAULT_PRINTER:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private static final DEFAULT_TAG:Ljava/lang/String; = "UnknownTag"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/android/systemui/log/LogMessageImplKt$DEFAULT_PRINTER$1;->INSTANCE:Lcom/android/systemui/log/LogMessageImplKt$DEFAULT_PRINTER$1;

    sput-object v0, Lcom/android/systemui/log/LogMessageImplKt;->DEFAULT_PRINTER:Lum/c;

    return-void
.end method

.method public static final synthetic access$getDEFAULT_PRINTER$p()Lum/c;
    .locals 1

    sget-object v0, Lcom/android/systemui/log/LogMessageImplKt;->DEFAULT_PRINTER:Lum/c;

    return-object v0
.end method
