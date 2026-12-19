.class public final Lcom/honeyspace/common/utils/ThreadVerifier;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/ThreadVerifier$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/utils/ThreadVerifier$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/ThreadVerifier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/ThreadVerifier$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/ThreadVerifier;->Companion:Lcom/honeyspace/common/utils/ThreadVerifier$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
