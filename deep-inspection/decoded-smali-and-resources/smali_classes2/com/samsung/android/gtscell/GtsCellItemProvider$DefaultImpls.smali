.class public final Lcom/samsung/android/gtscell/GtsCellItemProvider$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/GtsCellItemProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static getPrivateCategory(Lcom/samsung/android/gtscell/GtsCellItemProvider;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
