.class public final Lhn/c;
.super Lhn/d;
.source "SourceFile"


# static fields
.field public static final a:Lhn/c;

.field public static final b:Lhn/c;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lhn/c;

    invoke-direct {v0}, Lhn/c;-><init>()V

    sput-object v0, Lhn/c;->a:Lhn/c;

    new-instance v0, Lhn/c;

    invoke-direct {v0}, Lhn/c;-><init>()V

    sput-object v0, Lhn/c;->b:Lhn/c;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lhn/d;-><init>()V

    return-void
.end method
