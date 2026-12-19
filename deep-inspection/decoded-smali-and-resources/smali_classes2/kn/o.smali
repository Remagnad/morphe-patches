.class public final Lkn/o;
.super Lkn/v;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lkn/o;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/o;

    invoke-direct {v0}, Lkn/o;-><init>()V

    sput-object v0, Lkn/o;->INSTANCE:Lkn/o;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lkn/v;-><init>()V

    return-void
.end method


# virtual methods
.method public final s()Ljava/lang/String;
    .locals 0

    const-string p0, "null"

    return-object p0
.end method
