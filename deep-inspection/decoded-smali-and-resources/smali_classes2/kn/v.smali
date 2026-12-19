.class public abstract Lkn/v;
.super Lkn/j;
.source "SourceFile"


# static fields
.field public static final Companion:Lkn/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/u;

    invoke-direct {v0}, Lkn/u;-><init>()V

    sput-object v0, Lkn/v;->Companion:Lkn/u;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lkn/j;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract s()Ljava/lang/String;
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
