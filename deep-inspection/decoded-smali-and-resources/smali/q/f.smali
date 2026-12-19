.class public final Lq/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/k;


# static fields
.field public static final a:Lq/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lq/f;

    invoke-direct {v0}, Lq/f;-><init>()V

    sput-object v0, Lq/f;->a:Lq/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "NeverEqualPolicy"

    return-object p0
.end method
