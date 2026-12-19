.class final Lcom/honeyspace/common/utils/BixbySearchUtils$NotSupportFinderSearchException;
.super Ljava/lang/IllegalArgumentException;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/BixbySearchUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NotSupportFinderSearchException"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "Not support Finder Search"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-void
.end method
