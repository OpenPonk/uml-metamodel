"
Test double modeling UML Property and TemplateParameter single-valued links, including association/owningAssociation subsetting, owningClass, disjoint composite lowerValue/upperValue, and ownedDefault/default subsetting.
"
Class {
	#name : 'OPUMLTestProperty',
	#superclass : 'OPUMLTestCompositeElement',
	#instVars : [
		'association',
		'owningAssociation',
		'owningClass',
		'lowerValue',
		'upperValue',
		'default',
		'ownedDefault'
	],
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'accessing' }
OPUMLTestProperty >> association [

	^ association
]

{ #category : 'accessing' }
OPUMLTestProperty >> association: anAssociation [

	| oldAssociation |
	oldAssociation := association.
	association := anAssociation.
	(OPUMLToOneLink on: self slot: #association:)
		oppositeToMany: #memberEnds;
		updateFrom: oldAssociation to: anAssociation
]

{ #category : 'accessing' }
OPUMLTestProperty >> default [

	^ default
]

{ #category : 'accessing' }
OPUMLTestProperty >> default: anElement [

	| oldDefault |
	oldDefault := default.
	default := anElement.
	(OPUMLToOneLink on: self slot: #default:) updateFrom: oldDefault to: anElement
]

{ #category : 'accessing' }
OPUMLTestProperty >> lowerValue [

	^ lowerValue
]

{ #category : 'accessing' }
OPUMLTestProperty >> lowerValue: anElement [

	| oldValue |
	oldValue := lowerValue.
	lowerValue := anElement.
	(OPUMLToOneLink on: self slot: #lowerValue:)
		beComposite;
		updateFrom: oldValue to: anElement
]

{ #category : 'accessing' }
OPUMLTestProperty >> ownedDefault [

	^ ownedDefault
]

{ #category : 'accessing' }
OPUMLTestProperty >> ownedDefault: anElement [

	| oldDefault |
	oldDefault := ownedDefault.
	ownedDefault := anElement.
	(OPUMLToOneLink on: self slot: #ownedDefault:)
		beComposite;
		supersetSelectors: #( #default: );
		updateFrom: oldDefault to: anElement
]

{ #category : 'accessing' }
OPUMLTestProperty >> owningAssociation [

	^ owningAssociation
]

{ #category : 'accessing' }
OPUMLTestProperty >> owningAssociation: anAssociation [

	| oldAssociation |
	oldAssociation := owningAssociation.
	owningAssociation := anAssociation.
	(OPUMLToOneLink on: self slot: #owningAssociation:)
		oppositeToMany: #ownedEnds;
		supersetSelectors: #( #association: );
		updateFrom: oldAssociation to: anAssociation
]

{ #category : 'accessing' }
OPUMLTestProperty >> owningClass [

	^ owningClass
]

{ #category : 'accessing' }
OPUMLTestProperty >> owningClass: aClass [

	| oldClass |
	oldClass := owningClass.
	owningClass := aClass.
	(OPUMLToOneLink on: self slot: #owningClass:)
		oppositeToMany: #ownedAttributes;
		updateFrom: oldClass to: aClass
]

{ #category : 'composite ownership' }
OPUMLTestProperty >> subsetSelectorsFor: aSlotSelector [

	aSlotSelector = #association: ifTrue: [ ^ #( #owningAssociation: ) ].
	aSlotSelector = #default: ifTrue: [ ^ #( #ownedDefault: ) ].
	^ super subsetSelectorsFor: aSlotSelector
]

{ #category : 'accessing' }
OPUMLTestProperty >> upperValue [

	^ upperValue
]

{ #category : 'accessing' }
OPUMLTestProperty >> upperValue: anElement [

	| oldValue |
	oldValue := upperValue.
	upperValue := anElement.
	(OPUMLToOneLink on: self slot: #upperValue:)
		beComposite;
		updateFrom: oldValue to: anElement
]
