.class public Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObservationData"
.end annotation


# instance fields
.field public app:Ljava/lang/String;

.field public elements:Lorg/json/JSONArray;

.field public height:I

.field public visibleText:Ljava/lang/String;

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->elements:Lorg/json/JSONArray;

    .line 79
    const-string v0, ""

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->visibleText:Ljava/lang/String;

    .line 80
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->app:Ljava/lang/String;

    return-void
.end method
