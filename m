Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.72.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797347763;
	b=fc2/NByYROefjjLTCcBdEEI1TdgWWdxCmgfeTZq/iUmOR5Qv2+eDBavlULGJaI663Z2t
	 IRhEc7DdjRH3F392DgRyfVB2ASsG4MR8mvIcZFVtyRpdlkk+8XoA8tt3xuByB6uhAMXoH
	 QM43STVlIucfGcOAL8DUqMxPlxM779+oAjSQi1KdMPCXgcfyFFev0hvEKLBtZURRfmo1I
	 j/Y3Ur+Gb3dhBQ53Up5qrqlEG34saNo3g+gxjJEUL/aycXaXfI7OBQq7nRjmoDZND5rTM
	 GuE8G3Yldqggoi10DqMn2P65F4WeeRqnjKJvCE3Male2sCi4ygiwOVmam8HYB+BBKmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347763;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xMHMh6PvjDODXVRo1h0jck5YsePjJ3I4oLkTkGCnGV4=;
	b=3PtZ8uiT/PEtFNNFDYYmsCsVc7u8e6zILQXsR+1E4dHm6AFKvgDmn/E1KsBopavj8bgw
	 gMAcu/CLPcPgYlQOCS6aWatmZP4gMOLK3eX2f0uVkmgPyzoVFE+nSOPPy0uFjfdAhjoS+
	 0FO0w07gpF3xfd7IJQfqAFi9e2Q3XqaEGD5cnMaMx4UogLy8RusdVR2LnF0V+7HijnCuP
	 sMAPk3gCxpr5czdk/HAB+rqLxR9eqVX9234Iz9JssoEaIMvw5xt4KB/fiJg/RzfAsI52J
	 u4Mgz3ftint1YMEnvQVL0BAHFZOUzjOtiHWsPP4IdEQd7FrOcK88gP/cbT20bs3hUIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pd4OzX9n;
	arc=fail smtp.remote-ip=52.101.72.53
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013053.outbound.protection.outlook.com [52.101.72.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D2B606A33B
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D2B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pd4OzX9n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FhvxvaP8427eZwcrsqzRkw1gk7l900ajMmzAKPMVFyTllkQfMjSlpA/oGPSUpVpjeNnp42bfuRY245P1xzK6HFPumfH37CXNTpyyxUaOfFn4bA69c5A2D6C8WjOYGr9pDsBZ7Zz+J/IxPL/R+uoAA0dlwgtTsE73OxrkwOHP+mCOVYlA+on+61EtHUykfzRgVLpe0XxQx5RRjSTbAfGjCL1gsIr13W420yFHd9M5Wx/otr5WoeLIrAIpA6dYkLVib9QDtHODKd4r4b3qnxmzJN2WYdk8svBATvhtq3a68J80/aTDcNUxuKiOhmkLlH9hUB0CYtDHhsCrY+ItUKuUSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IqIkSQ2f+boqh4hqjMIDcUr4KOiiXzaHv0ivdjFQats=;
 b=RujRUFSguF9OhTqm4eVTwJ6Ce0GKwW1wl7PZvmkb7UqfWkUQP+mc8/UT5Ppr++9quMKiCfutG4a803GDRl3K9OcfcF7nfty4V/kcg981rXb8I1RPFwReoMkGdUIfH80tb9CsLs5NZWX2gjY/l2vjOcy+bqiQf5Rh5O8unvDRIH1OzDk4lzI+/ngxYBFePuhh7vOu1N5ADFs1sSRWMofQ41mRrrh3Rw9+mxeUw/LqRktkEZ2U+lvXNZvGxXk29Xf631rgwrSw9SKtBt+XIKACghUq8Rmcg4Vvqtj26K7uo+CSRSWAaLvQwDMDepGBOwrRskFok30xXB4fUIewxn9neg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IqIkSQ2f+boqh4hqjMIDcUr4KOiiXzaHv0ivdjFQats=;
 b=pd4OzX9nkH15RfJaMk/NMqOvpvrZ/Js7tvvshbEbWKgLPNvjRAENxoPsA6cNjsCLzeQA9fZoQsRD1R2qYJgkYRMIWtAAj9g2JEisFZ/aiufM428vUFeaIFs9ou22YwEmMXAo6crgMYod8bc6gg80ZNSxBsao5FFoQ/Mh9safbOcPv1+TunwUey2L4Q0cv9VXztmTBRSBzHmnclEGjRulLFc7QhSLKmtjcBMcINfsQ2VRcw7mfiHARYmc+T+yd9xw+cXNTl2WbLQ2lHlYc/D1IgJA9UEC+AAtMI7Pdu5VG+cpq6qGuYwTMw4h1V4iWZiqpBX+XCPZKAg0RWURKhaTlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8366.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:15:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:15:58 +0000
Date: Tue, 15 Dec 2026 09:15:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Amelie Delaunay <amelie.delaunay@foss.st.com>
Cc: sashiko-reviews@lists.linux.dev, Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	"moderated list:ARM/STM32 ARCHITECTURE" <linux-stm32@st-md-mailman.stormreply.com>
Subject: Re: [PATCH v3 3/4] dmaengine: stm32-dma3: validate LLI pool
 allocations and fix cleanup
Message-ID: <ayFZpaTDcjRI-hkI@SMW015318>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
 <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
 <sashiko-outbox-257037@kernel.org>
 <ayBynQQvlOVY5lu5@lizhi-Precision-Tower-5810>
 <b1b5831d-1eef-45b4-bb40-41c20899e1ca@foss.st.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b1b5831d-1eef-45b4-bb40-41c20899e1ca@foss.st.com>
X-ClientProxiedBy: PH8PR07CA0030.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8366:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1fc3fd3c-4ec1-4b85-84f2-b2fc9ce04885
request-id: 21753cdd-bed9-44c1-836c-08df5abe52a8
X-MS-Office365-Filtering-Correlation-Id: 21753cdd-bed9-44c1-836c-08df5abe52a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261022113327099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HaPN/IcbfduL4jMV/sm43WluINP01ud3NL2wzA1+xHtVvn46Bij2y8rIEVEVsvJqrHBmQ3UwNj46GuIshAwAzjXcpwRZaWKRgBm4j9i1X/4sl26bBMu4Z5HcEdrWyOZ4MHQW0YNAdWIm8oOOuk0Bnhq4SMFZg2ya68sG3uWwoZvNpmp06DWICisTcNe7fdPGLotKTBbXri2bRG+COCO8Z6IJw5NBS7iCRGOZq7nbVWs7lzeQGpXD4THGsW79GXqFWjFw8McYx9fWfFxcn7d5/SCpvbzdx5I21hIYPOFnyzKDV3tS24gFIAFX9RhYhbXR7RMKJPMUQvuStw7BqoCIEcuoLxoCxLtivKG32Ffxzh1+ZXezxYqpJVNwxvcKjQK8J+LdyRWg6cbUSapGxyD7kVGhJn1hmpGhrSF8PyrbMou+IQB2Ohr+Nh88RS+eLxKd4OMoMBZkROVV/XC/XlHhorJXCSLf/Jx+qNvQoC15CGelE0zuYwY4pzki3Jj8WUGjjla0ammBpYb+K75IdD72Gvtk/pyXzIO6qgjHIxSlr1yAXdwx68hbVrRcbDnFhKLBREHWxSErqP/Q9R+833jXBFUA5bnANxTrQnCax2Bopdg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?LRGbNCVVxeN5Xwu6lTfAmdA+NMsCvMVGvLrYjrliz/LvDmIzsjlUjdkcht?=
 =?iso-8859-1?Q?+CppOwiafyXjweVX6UyyjFF2tAwwLl4EhSgYwnpuaEuZDCR2IRc6B5aDgQ?=
 =?iso-8859-1?Q?BPwS9XgzrAW3R4JyupVJYCaWQqUG9rKU2pEIfK0aJ+t1N5P4O2l8GDIRnI?=
 =?iso-8859-1?Q?dUxLPRmmBXHsx5t5wyEcPUlG65CRAeHmod0AFmC/HhAEVYE+ZUPL9sZX3m?=
 =?iso-8859-1?Q?Lr1Qd+ftrgv8+gOEwjUTrEhh+YkDRjuweLE1szApjV2dRsAPJ3nVSXxOQ7?=
 =?iso-8859-1?Q?F5pQXoAbKhfo8N0anGfX22W1nsHVZuF3eOh+01GKSvIPyaBSe17azVzD2X?=
 =?iso-8859-1?Q?en9iYQqV6RZ5UVCs7Lm4Pl+UuiDTNKz2X6WwTMGqTnUJXwIV7THLPpO89a?=
 =?iso-8859-1?Q?XQIQQDUFpA+Jrh3i4wUUyujhoUzmCfS3EdoiEhkOHffb0Khh+tzIlsoCBw?=
 =?iso-8859-1?Q?krtm2ui9e+O4hZKZDi2qvmMq1PPGpzVyWHbFA+6cHhhnnhsXLIlO/0mFrl?=
 =?iso-8859-1?Q?ExBtECNhkIb1oygToRND/s2Q6sLhcXBPR1l1mxJeyOZs+uS+XvZgRUQBP4?=
 =?iso-8859-1?Q?d66lEGHcRwVUGrEGbJX7GqLCZUJblK0Ans4SFXUiwMOlnK5xAh5X2B0IHm?=
 =?iso-8859-1?Q?In4C1kvFWLVbI44fiBKB0hD8rBVv+1t9fFoh8HDwoIbzB7XNBB36h+zHVY?=
 =?iso-8859-1?Q?9+V08IwjzcVuaDDN8rZ+Ih37dBIYQcITE7jmgK18S8EJc1gqNnXrdW7+nw?=
 =?iso-8859-1?Q?2xYT5wTk1suwonYeAWHZK0XgynFqvarN1WKQ+inBXfsFPSLr92rMi2B602?=
 =?iso-8859-1?Q?L8wHSWWNNv3oXwcIQNIEb8WTjVJ4ByXPH/2JcimN7iGyDyNX4ni/jckRCf?=
 =?iso-8859-1?Q?EzDV3wZBjeQdKo1PiXCC9xbOD467UNMd0KbSa9Ok+OF8wrdKt4IjDZsuwo?=
 =?iso-8859-1?Q?vVSEX7ehcPVb2oqfxeMRYpIRHmKj6B/Vx44jdIate17fv8KKu6k0mMfdrm?=
 =?iso-8859-1?Q?DQPtO3pQ0M/OAgd0njaja++AFy8EJVvd/3QxCOcvg6OoCB/PCK8pD+2RyQ?=
 =?iso-8859-1?Q?AotwxMi/yqvPswLqejtC0i1ooDREyuzL61OY2D/ks97trZq+V98etsMqtL?=
 =?iso-8859-1?Q?aFNuYP+ai4p/JomZWlYMc7FuucbImfHDlBSM/+o2NeDcZqF7O7Q1lVsvKd?=
 =?iso-8859-1?Q?xcX3A18u7DVrcl67j63nwMn6sxsAyuCu0mokEIhMoJb4kjcpLl3JA8Jdmn?=
 =?iso-8859-1?Q?dAWshkgkEtdhRqEAEokkVGOBsFBY/hXNrMhODDaqycw/kNIUqBZgnCoCiZ?=
 =?iso-8859-1?Q?totl1zZeyQZv3vewkkfidNwH2ZfEsxXh7p3x1njCjwdGFfzmO/DeHWV3Al?=
 =?iso-8859-1?Q?iH3Lhk0Eo1xseIZeoteileZNAR4h9dcu1TZKzxRsbEsqF0Z4ezlMmp/rT+?=
 =?iso-8859-1?Q?mM9PJ/oxyui6VTETX+iIlZpEql0bcQf719SxYGETlKh4rpqfCoVpVTAHjx?=
 =?iso-8859-1?Q?2w3ThzfI4IVHONKjYj5qUUpObtPZSVwWuni5zmwMTmyPgSUDk3uze+FpwF?=
 =?iso-8859-1?Q?VP2fLfpS2MPTBsWv9jHh53XnGZBLgNJCMAWVfOcECzKiIVhGd1CFE640C1?=
 =?iso-8859-1?Q?7KjG65fDlIMlaYKRSqn26E37c6iJv8J13I6ZMzofoDGAZCsNfAZy3IpPnY?=
 =?iso-8859-1?Q?j8oJy6u3rmryUN/lZlvddwX6+NvU3q5/RYB87ntNEIJL6lEidug0Ow6ihp?=
 =?iso-8859-1?Q?d+gV62XRB9gbq/0EREDkyAkIotXo8DjlYXhNND2j3mpW9+RW5O9aoM2YJs?=
 =?iso-8859-1?Q?agOsrUKJ377jzsJCl/FbuwRtO94CcfyUUuobBjP5VXr4ABvuiqDp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21753cdd-bed9-44c1-836c-08df5abe52a8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:15:58.9021
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K+5WKedlO3SF3uEvtk06ImrjEk1VPinrk5uCBQvjbddX35iriL+TzcfhjtDm04I5h3d6J+nmuRgnbJVSyxEUReCDIjmpblWaCaCjDQaHgMmOj9FzJWKrSZHBXMFyvVy4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8366

On Tue, Dec 15, 2026 at 10:36:37AM +0100, Amelie Delaunay wrote:
> On 12/14/26 23:50, Frank Li wrote:
> > On Tue, Dec 08, 2026 at 04:33:56PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [High] dmaengine: stm32-dma3: window check wedges LIFO lli_pool and
> > >    breaks >128 LLIs
> > > --
> > >
> > > commit 4de97994c69cec1a46af746dcbb5e9a3cb3d9232
> > > Author: Amelie Delaunay <amelie.delaunay@foss.st.com>
> > >
> > > dmaengine: stm32-dma3: validate LLI pool allocations and fix cleanup
> > >
> > > This patch checks that all hardware descriptors allocated for a linked
> > > list in stm32_dma3_chan_desc_alloc() fall in the same 64 KiB CLBAR_LBA
> > > window, updates the error path to free the descriptor that failed the
> > > check, and simplifies swdesc->ccr initialization.
> > >
> > > > diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
> > > > index f7e3ad61c8237..afd6b61cbecdc 100644
> > > > --- a/drivers/dma/stm32/stm32-dma3.c
> > > > +++ b/drivers/dma/stm32/stm32-dma3.c
> > >
> > > [ ... ]
> > >
> > > > @@ -419,18 +420,38 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
> > > >   							&swdesc->lli[i].hwdesc_addr);
> > > >   		if (!swdesc->lli[i].hwdesc)
> > > >   			goto err_pool_free;
> > > > +
> > > > +		last_alloc_idx = i;
> > > > +
> > > > +		if (i == 0) {
> > > > +			base_addr = swdesc->lli[0].hwdesc_addr & CLBAR_LBA;
> > > > +			continue;
> > > > +		}
> > > > +
> > > > +		/*
> > > > +		 * dma_pool boundary=SZ_64K only guarantees that one allocation does not span a 64KB
> > > > +		 * boundary. It does not guarantee that all allocations of a given linked-list land
> > > > +		 * in the same 64KB address window required by CLBAR/CLLR addressing.
> > > > +		 */
> > > > +		if (base_addr != (swdesc->lli[i].hwdesc_addr & CLBAR_LBA)) {
> > > > +			dev_err(vchan_chan_dev(&chan->vchan), "LLI crosses a 64KB window (%pad)\n",
> > > > +				&swdesc->lli[i].hwdesc_addr);
> > > > +			goto err_pool_free;
> > > > +		}
> > > >   	}
> > > > -	swdesc->ccr = 0;
> > > >
> > > >   	/* Set LL allocated port */
> > > > -	swdesc->ccr &= ~CCR_LAP;
> > > > +	swdesc->ccr = FIELD_PREP(CCR_LAP, 0);
> > > >
> > > >   	return swdesc;
> > > >
> > > >   err_pool_free:
> > > >   	dev_err(vchan_chan_dev(&chan->vchan), "Failed to alloc descriptors\n");
> > > > -	while (--i >= 0)
> > > > -		dma_pool_free(chan->lli_pool, swdesc->lli[i].hwdesc, swdesc->lli[i].hwdesc_addr);
> > > > +	while (last_alloc_idx >= 0) {
> > > > +		dma_pool_free(chan->lli_pool, swdesc->lli[last_alloc_idx].hwdesc,
> > > > +			      swdesc->lli[last_alloc_idx].hwdesc_addr);
> > > > +		last_alloc_idx--;
> > > > +	}
> > > >   	kfree(swdesc);
> > > >
> > > >   	return NULL;
> > >
> > > [Severity: High]
> > > Can this window check and reverse-order rollback wedge chan->lli_pool on
> > > 4 KiB page kernels and break valid transfers with more than 128
> > > descriptors?
> > >
> > > chan->lli_pool uses 32-byte blocks, which dma_pool_create_node() backs
> > > with PAGE_SIZE pages (128 descriptors per page on 4 KiB kernels).  All
> > > free blocks across pages share a single LIFO freelist (pool->next_block),
> > > and backing pages stay in the pool until dma_pool_destroy().
> > >
> > > If k free blocks (1 <= k < count) from a page in window A sit at the head
> > > of pool->next_block while an active or reused descriptor holds the rest
> > > of that page, index k gets a block from window B and jumps to
> > > err_pool_free.
> > >
> > > Freeing last_alloc_idx down to 0 pushes the window-B block first and the
> > > k window-A blocks back on top, restoring the exact failing prefix.  Every
> > > retry with count > k then fails with two unratelimited dev_err() messages
> > > until smaller transfers drain the prefix or the channel is released.
> > >
> > > Separately, stm32_dma3_chan_desc_alloc() permits up to CLLR_LA / 32
> > > (2047) descriptors, so any transfer needing more than 128 descriptors
> > > must span multiple 4 KiB pool pages and will fail whenever two of those
> > > pages land in different 64 KiB windows.
> > >
> > > Allocating each linked list as a single contiguous coherent buffer (or
> > > backing the pool with a 64 KiB allocation) would keep all descriptors in
> > > one window without poisoning a shared LIFO pool.
> >
> > If your hardware have such limitaion, I suggest this method to fix this
> > problem, alloc a 64k/4k a single contiguous coherent buffer when alloc
> > dma-chan. reject all request when need more than 64k/4k descriptors.
> >
> > Generally, needn't so many desc in real case.
> >
> > Frank
> >
>
> Hi Frank,
> Thanks for your comment. It confirms my thinking about dropping this patch
> and reworking the whole linked-list allocation, since I also need to add
> support for LLI using internal RAM.
>
> Patch 1, 2 and 4 are still valid, and patch 3 is dropped pending the new
> implementation.

Yes, I already marked 1, 2, 4 at patchwork. You can improve 3 later.

Frank

>
> Vinod, would you prefer that I send a new version without patch 3 ?
>
> Thanks,
> Amelie
> > >
> > > --
> > > Sashiko AI review · https://sashiko.dev/#/patchset/20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com?part=3
>
