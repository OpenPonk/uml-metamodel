"
Test double modeling UML Namespace, Operation, ProtocolTransition, Activity, Dependency, and TemplateParameter link topologies for multi-level subsetting, diamond composite subsets, many-to-many subsets, and one-to-one composite pairs.
"
Class {
	#name : 'OPUMLTestContainer',
	#superclass : 'OPUMLTestCompositeElement',
	#instVars : [
		'packagedElements',
		'ownedRules',
		'preconditions',
		'bodyCondition',
		'guard',
		'preCondition',
		'classifierBehavior',
		'groups',
		'nodes',
		'structuredNodes',
		'clients',
		'clientDependencies',
		'implementingClassifier',
		'interfaceRealizations',
		'ownedParameteredElement',
		'parameteredElement',
		'owningTemplateParameter',
		'templateParameter'
	],
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'accessing' }
OPUMLTestContainer >> bodyCondition [

	^ bodyCondition
]

{ #category : 'accessing' }
OPUMLTestContainer >> bodyCondition: aRule [

	| oldRule |
	oldRule := bodyCondition.
	bodyCondition := aRule.
	(OPUMLToOneLink on: self slot: #bodyCondition:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #ownedRules );
		updateFrom: oldRule to: aRule
]

{ #category : 'accessing' }
OPUMLTestContainer >> classifierBehavior [

	^ classifierBehavior
]

{ #category : 'accessing' }
OPUMLTestContainer >> classifierBehavior: aBehavior [

	| oldBehavior |
	oldBehavior := classifierBehavior.
	classifierBehavior := aBehavior.
	(OPUMLToOneLink on: self slot: #classifierBehavior:)
		supersetSelectors: #( #ownedRules );
		updateFrom: oldBehavior to: aBehavior
]

{ #category : 'accessing' }
OPUMLTestContainer >> clientDependencies [

	^ clientDependencies ifNil: [
			  clientDependencies := (OPUMLManyToManyLinks on: self opposite: #clients)
				                        slotSelector: #clientDependencies;
				                        yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> clients [

	^ clients ifNil: [
			  clients := (OPUMLManyToManyLinks on: self opposite: #clientDependencies)
				             slotSelector: #clients;
				             yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> groups [

	^ groups ifNil: [
			  groups := (OPUMLToManyLinks on: self)
				            slotSelector: #groups;
				            beComposite;
				            yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> guard [

	^ guard
]

{ #category : 'accessing' }
OPUMLTestContainer >> guard: aRule [

	| oldRule |
	oldRule := guard.
	guard := aRule.
	(OPUMLToOneLink on: self slot: #guard:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #ownedRules );
		updateFrom: oldRule to: aRule
]

{ #category : 'accessing' }
OPUMLTestContainer >> implementingClassifier [

	^ implementingClassifier
]

{ #category : 'accessing' }
OPUMLTestContainer >> implementingClassifier: aClassifier [

	| oldClassifier |
	oldClassifier := implementingClassifier.
	implementingClassifier := aClassifier.
	(OPUMLToOneLink on: self slot: #implementingClassifier:)
		oppositeToMany: #interfaceRealizations;
		supersetSelectors: #( #clients );
		updateFrom: oldClassifier to: aClassifier
]

{ #category : 'accessing' }
OPUMLTestContainer >> interfaceRealizations [

	^ interfaceRealizations ifNil: [
			  interfaceRealizations := (OPUMLToManyLinks on: self opposite: #implementingClassifier:)
				                           slotSelector: #interfaceRealizations;
				                           beComposite;
				                           beNamespaceMember;
				                           supersetSelectors: #( #clientDependencies );
				                           yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> nodes [

	^ nodes ifNil: [
			  nodes := (OPUMLToManyLinks on: self)
				           slotSelector: #nodes;
				           beComposite;
				           yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> ownedParameteredElement [

	^ ownedParameteredElement
]

{ #category : 'accessing' }
OPUMLTestContainer >> ownedParameteredElement: anElement [

	| oldElement |
	oldElement := ownedParameteredElement.
	ownedParameteredElement := anElement.
	(OPUMLToOneLink on: self slot: #ownedParameteredElement:)
		oppositeToOne: #owningTemplateParameter:;
		beComposite;
		supersetSelectors: #( #parameteredElement: );
		updateFrom: oldElement to: anElement
]

{ #category : 'accessing' }
OPUMLTestContainer >> ownedRules [

	^ ownedRules ifNil: [
			  ownedRules := (OPUMLToManyLinks on: self)
				                slotSelector: #ownedRules;
				                beComposite;
				                beNamespaceMember;
				                yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> owningTemplateParameter [

	^ owningTemplateParameter
]

{ #category : 'accessing' }
OPUMLTestContainer >> owningTemplateParameter: aParameter [

	| oldParameter |
	oldParameter := owningTemplateParameter.
	owningTemplateParameter := aParameter.
	(OPUMLToOneLink on: self slot: #owningTemplateParameter:)
		oppositeToOne: #ownedParameteredElement:;
		supersetSelectors: #( #templateParameter: );
		updateFrom: oldParameter to: aParameter
]

{ #category : 'accessing' }
OPUMLTestContainer >> packagedElements [

	^ packagedElements ifNil: [
			  packagedElements := (OPUMLToManyLinks on: self)
				                      slotSelector: #packagedElements;
				                      beComposite;
				                      beNamespaceMember;
				                      yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> parameteredElement [

	^ parameteredElement
]

{ #category : 'accessing' }
OPUMLTestContainer >> parameteredElement: anElement [

	| oldElement |
	oldElement := parameteredElement.
	parameteredElement := anElement.
	(OPUMLToOneLink on: self slot: #parameteredElement:)
		oppositeToOne: #templateParameter:;
		updateFrom: oldElement to: anElement
]

{ #category : 'copying' }
OPUMLTestContainer >> postCopy [

	super postCopy.
	packagedElements := nil.
	ownedRules := nil.
	preconditions := nil.
	bodyCondition := nil.
	guard := nil.
	preCondition := nil.
	classifierBehavior := nil.
	groups := nil.
	nodes := nil.
	structuredNodes := nil.
	clients := nil.
	clientDependencies := nil.
	implementingClassifier := nil.
	interfaceRealizations := nil.
	ownedParameteredElement := nil.
	parameteredElement := nil.
	owningTemplateParameter := nil.
	templateParameter := nil
]

{ #category : 'accessing' }
OPUMLTestContainer >> preCondition [

	^ preCondition
]

{ #category : 'accessing' }
OPUMLTestContainer >> preCondition: aRule [

	| oldRule |
	oldRule := preCondition.
	preCondition := aRule.
	(OPUMLToOneLink on: self slot: #preCondition:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #guard: );
		updateFrom: oldRule to: aRule
]

{ #category : 'accessing' }
OPUMLTestContainer >> preconditions [

	^ preconditions ifNil: [
			  preconditions := (OPUMLToManyLinks on: self)
				                   slotSelector: #preconditions;
				                   beComposite;
				                   beNamespaceMember;
				                   supersetSelectors: #( #ownedRules );
				                   yourself ]
]

{ #category : 'accessing' }
OPUMLTestContainer >> structuredNodes [

	^ structuredNodes ifNil: [
			  structuredNodes := (OPUMLToManyLinks on: self)
				                     slotSelector: #structuredNodes;
				                     beComposite;
				                     supersetSelectors: #( #groups #nodes );
				                     yourself ]
]

{ #category : 'composite ownership' }
OPUMLTestContainer >> subsetSelectorsFor: aSlotSelector [

	aSlotSelector = #ownedRules ifTrue: [ ^ #( #preconditions #bodyCondition: #guard: #classifierBehavior: ) ].
	aSlotSelector = #guard: ifTrue: [ ^ #( #preCondition: ) ].
	aSlotSelector = #groups ifTrue: [ ^ #( #structuredNodes ) ].
	aSlotSelector = #nodes ifTrue: [ ^ #( #structuredNodes ) ].
	aSlotSelector = #clients ifTrue: [ ^ #( #implementingClassifier: ) ].
	aSlotSelector = #clientDependencies ifTrue: [ ^ #( #interfaceRealizations ) ].
	aSlotSelector = #parameteredElement: ifTrue: [ ^ #( #ownedParameteredElement: ) ].
	aSlotSelector = #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ super subsetSelectorsFor: aSlotSelector
]

{ #category : 'accessing' }
OPUMLTestContainer >> templateParameter [

	^ templateParameter
]

{ #category : 'accessing' }
OPUMLTestContainer >> templateParameter: aParameter [

	| oldParameter |
	oldParameter := templateParameter.
	templateParameter := aParameter.
	(OPUMLToOneLink on: self slot: #templateParameter:)
		oppositeToOne: #parameteredElement:;
		updateFrom: oldParameter to: aParameter
]
