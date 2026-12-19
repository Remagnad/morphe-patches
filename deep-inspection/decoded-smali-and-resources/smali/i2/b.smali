.class public abstract Li2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx1/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Li2/a;

    invoke-direct {v0}, Li2/a;-><init>()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(I)Ljava/util/List;
.end method

.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "AbstractAppDataListFactory"

    return-object p0
.end method
