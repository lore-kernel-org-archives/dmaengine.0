Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345375;
	b=BgpLga1FJ9+FQd+WYlY76YOcqAgQKIRk5hJrBNXrIf/4wbl7BR5Eso9ynphNxjphqBOh
	 e/sw58Dxn+VergrD0Np66lZcfxVDWkSvlSh5fN0sd97Q44ENnbiuHcqzDKWBFHxwUZIDq
	 Mf6Ktc/IAW7BGTVNu8+YTjerMIOgu7FK7dPgjbhbNnjaynahbpBdHwmQo7iJzQlUfi6M1
	 0hlUqe0EIlVa+OeLqzfUow+LDqs62bIOKy78TiIoQzesAI9q0m+OazEPXHas+cfLlsuSC
	 9NhC5S+HaQn/m77RQSDCB25TPvCsS8jTB9jy5JVDARb/yZKWrRr41DrNr/ge9o1pOCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345375;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sQ1OqS+/5pcJmsDiDHTEC6PpD/kWTGyPyQhlFmC6ZlI=;
	b=cyYd6oV1d2LOintDUSEBD1MxZjjR0h7LlEQrbEKXx5bvh/UyJPHIqEvhoI9cv7eFZ7hm
	 M+iKBxwHaOCEUOujjAuMQ4Q5mPJK2HYVxUEoNO2OtQwW1/FGFcfJZm4G3k39nRwD0iD04
	 CagxzDQ237IMfDTnpI4duufuqXOGZ5xJ+jfVSlsQtTYlkY9qQxndGH6bj6OcDqWPXAn9Z
	 WvILcNA5uZOB204av5VZF4p4YcHWQUuXoRLHMOkY5HVLOUT/mb4e5Sldo3SMtU/8QsTot
	 q5KKge442mJrCAFv0dOeAhMAI1gtX0fG3TG/OApNG4QdfzqCTwCTc4ywkaHpax56riw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b7OKQH14;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.42
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013042.outbound.protection.outlook.com [52.101.72.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EDA606A329;
	Tue, 15 Dec 2026 14:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b7OKQH14
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lX8fqMHeZgSO8XQSZTtx26R5LO7RaVpD1HLMfmJSs85hVdb3wuu5xuqr5xBk+QvY5CT29l7jJDkxmvzCdJ1Cl60zZgdtcnKnGfYQvyhgBX0+FnzDO1PoxV7SkG5bf5AQ0Jl35e+tCD5K+J9MQX113SDHRUQNBY97f5p4g/qWZXsFCCX6ItCZG3XQUh4UcH3GDzkwyhAXd48n14QtVVlA3q767nbEk311raL0kKXn/ep6KbuETST3zLPiHne+6fuXauQp7tT3zQ4UIVz29I8YfUJJgWdo0gPO2rMRXgphJOQon0vPHp5UGWYDrxReVgto5aJshE2WIOYfNItoBLaS5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sQ1OqS+/5pcJmsDiDHTEC6PpD/kWTGyPyQhlFmC6ZlI=;
 b=lip7vKTL9aBVYhJqbj5a/OVRYwwVVUQakzkvauahBstdZ8f06lKyzLAGXTmdVfx5gcR4zKWKrlzCKc8vpF7TiKAuLmCIC2dZobd+PGLXoKcON/hFd+WtkZ8wXBabOWoHUNpXLggymvLeJiBpwZ1WynKCNPBZps4YZmem3OCL/vsewMgNsmzjaV2f7IGEz/tx6mfxtttuUWlHgnimIubk2W473tWZg3DfZAgsYAu6xSsuRzDC/nBv5iZzrXPe9n0jE393Maum1G4Zd2/hNnqExTgfocnVtTfYKvEJBzWOWBO4LCu0icdp8i2nIIf1FIPEL2KFlRMwIDQpaUjwGcTs5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sQ1OqS+/5pcJmsDiDHTEC6PpD/kWTGyPyQhlFmC6ZlI=;
 b=b7OKQH14GacJObhLZs+ourc8AE5CSL9LZibhpVcTyEai8/9bcl/zpQuRFe6M0X3godrboz1WJm8tAMlBoMihHY6zb/Of9AKBFS7h/mJsP8aUC65+Z4IgHCM79FS9ZZlU5pInVPvNXrfaUsOgiGxrEB8yPkekHAUNOPvqTuryYsALqzDHBlSrR4EFACoQ0NmbLHeW5bsu0439AqKNQBnrEjtyueEixaLNHjSTc0vnjKq98Xuz8Oplou2ooQLM2yEX16KuHVwviefGYMAGnpgqZZsH2Gin+kC/mZAFoaKM0n7O4ys6yAphw+5zqFPz/SZlLXDAkeCCs/GdYGVaEsn/BA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11850.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:36:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:36:06 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 15 Dec 2026 09:35:49 -0500
Subject: [PATCH v2 1/3] dmaengine/rio: rename dmaengine_prep_rio_sg() to
 dmaengine_prep_slave_sg_context()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-rio_sg-v2-1-2cc66784028b@nxp.com>
References: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
In-Reply-To: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, 
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>
Cc: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sound@vger.kernel.org, imx@lists.linux.dev, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345356; l=2977;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=r1TQ+jyUy8eIuVLvb8JPNTU31qw5cA6OR2JN402N72Q=;
 b=zuChX+jsmHt14Z2U+BIKxtO1yXLempyY9aUIbET4vi3nmtHjX3V51342LRE8dCrs+2VbOcqKN
 uHPH+BM8HNuAvQfC9JU+O2ai56/5FNe2tD7ZZnOMh7JZVVFYj8+DhiH
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH1PEPF0001330F.namprd07.prod.outlook.com
 (2603:10b6:518:1::a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11850:EE_
X-MS-PublicTrafficType: Email
client-request-id: caf30159-4be2-4777-833c-3ca0cfcff0bb
request-id: fcee7dc2-12f6-439b-e361-08df5ab8c0ee
X-MS-Office365-Filtering-Correlation-Id: fcee7dc2-12f6-439b-e361-08df5ab8c0ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|23010399003|376014|7416014|18002099003|22082099003|921020|261026121527099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|261102130727099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DbJwr0oZ3Vc87VL329zg9s7o4rNWRxtdmNOCMObqGnWoq91XSyLNNz75ot89hrd2QO6ifSLzUjFU+gLUmYtbUMB7QbdKADqqSU560YdhHV/15s7/bi/m5OWLWsAhgnkS0wWpQvHs6JYdrVBN1J2E2o4CKuWWfL99DK0Yfl3+CHaQCzL+vzvKtrfUp+9mMBYjFnFJFq+2KIp44xBG167Gx7z6mbCTEcEA9BN9zc/IzTkkPtpM+kCza9YuP+udQqRRKNxY6+RTHXbBGyRCqffHeavHGh60lvlotVj6jCvHr6ExVGT7v7poa8ejKoqvNJOWO+Ece6NPap84M3ZdmPyMajyOJZGGB3fXzCG6yJC9HI96WTf6mUPRXn+M0abOZs6Ejt0zobDtwMfl21TSnWP44VxX8hOYC4CCUd0gNCrmMwpu7NsG00yquRTFyUOWxKnGNmCbZsYSOrIKxtFJtfpN2QWGyIr2C+dYri01vRT9QbmNUKTehM8W5latXNpaWaBDa8GASBix+bMSAR22Guy8rNjus4lu7ieLWcV2kxeCBi2rmMy3I4sk2pK/EsC3GIL+FRmIuCTpi4Dlvp6wZyGrQn81THClmSIkL22IY8FNEzGgZ0OjkfCpMPMCKp3sUgG4WLTPzIJCDDm9CnQdmW2x1w1OjWurIGTpxzbdHzLz0Sy/Mhhj+kNS/0DMDJudCaUhR4JvWgMOmnn7SUUpVIChuw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(376014)(7416014)(18002099003)(22082099003)(921020)(261026121527099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102130727099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzlMYm02Y1RsUkRocnZSc3ZoVWxia2xIMHhiTUZDWnRuLzVLSEVtNXdRVytp?=
 =?utf-8?B?Y2N2OE9ZaDhjVkkvMHNLdE1lOGtnOVMwS0ZBTDU4V0xRdFEyUmVMWEU3dU00?=
 =?utf-8?B?cmZxWXdOeHFHbkF3aFF0L3NDQW5jdkRUOHF6ZzZUL1RTbFM1NE00bG8vbDU1?=
 =?utf-8?B?Ni96NFduditLWkZNS1ZrcXZtak1HN0RITlpOdDlHMzdNbmRMVk9ma0FUTklo?=
 =?utf-8?B?dWxvUUcwQ2NETnpIeis1SFNtOUVLeEs3WkF1Q2NOWG9mV3ViOC9qbVJaTzBn?=
 =?utf-8?B?ZGEyWW9rNElaVzhTWlFGejF1T2tuekVFbW9yTWJEU0hHUUFrYVdOWWdtSTlj?=
 =?utf-8?B?dndTUlhvQVlMcDRrVUFQSTZmcEhhMGFQOXBmaThIVm9xdHBWMkxJNmN5YXlk?=
 =?utf-8?B?Vm1KK0owU2Z1bzQ3S0R0Z0hNTDE5TzkvTUZHajFWRnJHUGRhVzNLTk9TMGxm?=
 =?utf-8?B?UUc4bTFRejNQTWtwWnVYUU1TUkdmck8rcnVLMityTnhDWnBOaEgyb1pwQlZ1?=
 =?utf-8?B?NGM0MDRrTzFtNnpBUXJ6ZDMwZFdyR1JYTHVUSmlvV3RPM2tkNHZna0Z6NjNk?=
 =?utf-8?B?UVQxMklLL0NMYjBRVHZIcExiZVNNSWJwc0NOa3cwd0g1ZGZVZi9mbjZhdzJz?=
 =?utf-8?B?U1FmeWx4VEREVmRPT3EwTUxaM2Zldk5xQ1k5NVAyeDRBRDVlS0VuMnlmODVF?=
 =?utf-8?B?KzErRUNRV2hwN0ppb2Z4V0x0ZURiekJMT2lIYmQvb1hyaTA1TkxKM3NRTG9E?=
 =?utf-8?B?ZzQzamdUN1dqTkVXeVBZUmFHRkE4MHA5QituNDE4aTRHQmttTFRGTGNvTEwy?=
 =?utf-8?B?SlNaZUNLRitIRnhSb05lSWw2eWRBYkFDeDhUSC92YldoV3oycG9uODhsZFp6?=
 =?utf-8?B?NElpMW5zczJQNkhWbTM5V1FFMUhBTytTeDZvcDVEeDM1UE9GRnFCQitucjlz?=
 =?utf-8?B?R2dLKzd2WU14TmdFbElhRDIrQmJJb0VHckZEMzlVTUUySklSZWlwM2lUMFkz?=
 =?utf-8?B?NlBTd3hSWlVFYXo2WFUrRERqWEhjQ0ZrUzJPVEZNb29BMDJidzlMSHV0OGFs?=
 =?utf-8?B?bW5uMnh0WlFJMkZEeVU1M0VJMzc2NDlWb2lVVng3eHA3b09SRUxHK0RsbEtW?=
 =?utf-8?B?MUZKS3NCTENhZXpLdCswd08zbUVTenBlM0RMeWVJSVhGbElUZGMwL3lvdTZ2?=
 =?utf-8?B?VTJydm03Y3VOdkdieHJWZkxOdkVhU0xvc3BlcUJGc3ZqekxLM3NnbGxoTjZO?=
 =?utf-8?B?dXhiVlBGVzlpeGgzVXZYVzZWUGZ1a3hBMHFtNk4yTGxRSWFSanFKTm56WmhN?=
 =?utf-8?B?a2FnREFWd2FRV3dFcGR5MVBSOGZoK1lvVEtDSW51Y3QzbFlqT1V1M1hRTzBG?=
 =?utf-8?B?K1hyUithMWtMUFkzR0NPTit0SzBuT1dSb3J0VWJ4M08wSEpPY00ySEV0ZUVy?=
 =?utf-8?B?Vk9PYXlzUFM2eGlSRmF4d0IxYWJoRnlaaFNrTWtQWjVObVIxL0FYcCs3R05p?=
 =?utf-8?B?ayt3di9LOU0vUGRxK1FnL3RZUUVqOXJHL1FuMGtZOFprVWtmQzVXR3JUWVhl?=
 =?utf-8?B?eFdQdHovVC8wWVo1L0sxUzhiVmRGUEcrTlFXT1l5cm5kSHhSejZtM1lHeThE?=
 =?utf-8?B?ZUpVbEp4ZW5uYTgxNVFBaDcvWmxjb1lLUGo2Q0ZUTDJUZjVuNThyYXM4eUQy?=
 =?utf-8?B?M2lwT0VlV0J5M1lhZTdnMmdxNmQxNm5pUVYyNUUyckxzNmUxcWt1YVI1d29p?=
 =?utf-8?B?aDNCbkdoRDF1UVFtcDk0MWxaZGJpV1IyYkNKOG9NQUtzR2w4elhlSUJnMjg2?=
 =?utf-8?B?MityUDhyTjhCWHI2Kyt0My9rK08vTGZLQ3NPc1RHdmRkWUJmeVNCZHVyVjJ6?=
 =?utf-8?B?RHRMand6UDd3R0xUQW1qb0RTamEwTnNZc3p0Y1Z0d213cWMweDA3ZDJEYWxK?=
 =?utf-8?B?ZHBnYmxIT1QxZnA5SEMybzNGTDlTZFhUQi9SNDBKZFczQ3VRMzJmUTJhYjdz?=
 =?utf-8?B?TWFkZldEbjVyUGlYSElpYkZqdUJIeTdaQVpIbG5DYnRRTEsxTkc1cVk0UmlW?=
 =?utf-8?B?UnU5OEJxbE1vL2owb05nVWVOcW1IN0FIYi9RRDhMRlJmanNlWlAxSDhDaDVu?=
 =?utf-8?B?M2JrRVNpd1h3dnJ6WEU2SmRxZGJ5KzZGLzFlY0RiZW1yME5BWm9NNy9DUUxY?=
 =?utf-8?B?eXZ2SkJzRU1IZ3hpVVZuODBNQjZKdjJWd3ZLTGtuZFptelI0Q1FwaE9RYmM0?=
 =?utf-8?B?VWRVQ1pqaTEyYmdaMWlPS2VDYnA3UnQxOEx6NXhWNTYvdUFrUVJXQWNZVnhm?=
 =?utf-8?B?bHlkL3RuL0QwZEtYUWV6WEVnaHhNdStMdENnQUEyWlR1SHNWMDl1ejdHT2pW?=
 =?utf-8?Q?/ufuDIUmPklToLajIBqq+EdMCZMxLYDHUWJbY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcee7dc2-12f6-439b-e361-08df5ab8c0ee
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:36:06.7971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmGbcC5I1xyfjX3pDafEhdXtBMCRRb5AMx8AIt1BxaPN7pKQq64qh1dm4fr3wJXrcJpt2Kb4GwkaLllGwpvC1aDWQTV6igyN/HrnjdZGYKKewO93mam4FRy1SSTPK7aU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11850

From: Frank Li <Frank.Li@nxp.com>

Generalize dmaengine_prep_rio_sg() by renaming it to
dmaengine_prep_slave_sg_context() and changing the context parameter type
from 'struct rio_dma_ext *' to 'void *', making it suitable for
any DMA engine user that needs to pass context to device_prep_slave_sg().

Remove the CONFIG_RAPIDIO_DMA_ENGINE guard so the helper is
unconditionally available.

Update drivers/rapidio/rio.c to use the new API.

No functional change. Prepare to make struct dma_device private to the DMA
engine.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Change in v2
- none

Need go through DMA engineer tree to avoid build break.
---
 drivers/rapidio/rio.c     | 15 ++++++++-------
 include/linux/dmaengine.h |  9 +++------
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/rapidio/rio.c b/drivers/rapidio/rio.c
index f45e58b0971f5..9bba811f75da7 100644
--- a/drivers/rapidio/rio.c
+++ b/drivers/rapidio/rio.c
@@ -1804,20 +1804,21 @@ struct dma_async_tx_descriptor *rio_dma_prep_xfer(struct dma_chan *dchan,
 	u16 destid, struct rio_dma_data *data,
 	enum dma_transfer_direction direction, unsigned long flags)
 {
+	struct dma_async_tx_descriptor *tx;
 	struct rio_dma_ext rio_ext;
 
-	if (!dchan->device->device_prep_slave_sg) {
-		pr_err("%s: prep_rio_sg == NULL\n", __func__);
-		return NULL;
-	}
-
 	rio_ext.destid = destid;
 	rio_ext.rio_addr_u = data->rio_addr_u;
 	rio_ext.rio_addr = data->rio_addr;
 	rio_ext.wr_type = data->wr_type;
 
-	return dmaengine_prep_rio_sg(dchan, data->sg, data->sg_len,
-				     direction, flags, &rio_ext);
+	tx = dmaengine_prep_slave_sg_context(dchan, data->sg, data->sg_len,
+					     direction, flags, &rio_ext);
+
+	if (!tx)
+		pr_err("%s: prep_rio_sg == NULL\n", __func__);
+
+	return tx;
 }
 EXPORT_SYMBOL_GPL(rio_dma_prep_xfer);
 
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 9452bb2c04af7..d0906bcdabd6c 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -1070,20 +1070,17 @@ dmaengine_prep_config_single_safe(struct dma_chan *chan, dma_addr_t buf,
 	return dmaengine_prep_config_sg_safe(chan, &sg, 1, dir, flags, config);
 }
 
-#ifdef CONFIG_RAPIDIO_DMA_ENGINE
-struct rio_dma_ext;
-static inline struct dma_async_tx_descriptor *dmaengine_prep_rio_sg(
+static inline struct dma_async_tx_descriptor *dmaengine_prep_slave_sg_context(
 	struct dma_chan *chan, struct scatterlist *sgl,	unsigned int sg_len,
 	enum dma_transfer_direction dir, unsigned long flags,
-	struct rio_dma_ext *rio_ext)
+	void *context)
 {
 	if (!chan || !chan->device || !chan->device->device_prep_slave_sg)
 		return NULL;
 
 	return chan->device->device_prep_slave_sg(chan, sgl, sg_len,
-						  dir, flags, rio_ext);
+						  dir, flags, context);
 }
-#endif
 
 static inline struct dma_async_tx_descriptor *dmaengine_prep_dma_cyclic(
 		struct dma_chan *chan, dma_addr_t buf_addr, size_t buf_len,

-- 
2.43.0

