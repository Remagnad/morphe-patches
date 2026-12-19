.class public final Ldk/a;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"


# instance fields
.field public e:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ldk/a;->e:I

    return-void
.end method


# virtual methods
.method public final getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "com.android.internal.jank.InteractionJankMonitor"

    return-object p0
.end method
