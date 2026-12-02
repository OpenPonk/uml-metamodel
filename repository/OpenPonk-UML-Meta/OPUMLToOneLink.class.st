"
I provide utility methods to manage a synchronized bidirectional reference to a single UML object. I automatically attach or detach the opposite side of a relationship when the primary reference is updated.
"
Class {
	#name : 'OPUMLToOneLink',
	#superclass : 'Object',
	#instVars : [
		'owner',
		'slotSelector',
		'oppositeToManySelector',
		'oppositeToOneSelector',
		'isComposite',
		'isNamespaceMember',
		'supersetSelectors'
	],
	#category : 'OpenPonk-UML-Meta-Models',
	#package : 'OpenPonk-UML-Meta',
	#tag : 'Models'
}

{ #category : 'instance creation' }
OPUMLToOneLink class >> on: anOwner slot: aSlotSelector [

	^ self new setOwner: anOwner slot: aSlotSelector
]

{ #category : 'instance creation' }
OPUMLToOneLink class >> on: anOwner thisSelector: aThisSelector otherSelector: anOtherSelector updateFrom: anOldObject to: aNewObject [

	| thisSetter otherSetter |
	anOldObject = aNewObject ifTrue: [ ^ aNewObject ].
	thisSetter := (aThisSelector , ':') asSymbol.
	otherSetter := (anOtherSelector , ':') asSymbol.
	anOldObject ifNotNil: [ (anOldObject perform: anOtherSelector) = anOwner ifTrue: [ anOldObject perform: otherSetter with: nil ] ].
	aNewObject ifNotNil: [
			| otherThis |
			otherThis := aNewObject perform: anOtherSelector.
			otherThis = anOwner ifFalse: [
					otherThis ifNotNil: [ otherThis perform: thisSetter with: nil ].
					aNewObject perform: otherSetter with: anOwner ] ].
	^ aNewObject
]

{ #category : 'instance creation' }
OPUMLToOneLink class >> on: anOwner update: anOppositeSelector from: anOldObject to: aNewObject [

	anOldObject = aNewObject ifTrue: [ ^ aNewObject ].
	anOldObject ifNotNil: [ (anOldObject perform: anOppositeSelector) uncheckedRemove: anOwner ].
	aNewObject ifNotNil: [ (aNewObject perform: anOppositeSelector) uncheckedAdd: anOwner ].
	^ aNewObject
]

{ #category : 'private' }
OPUMLToOneLink >> attachNew: aNewObject [

	oppositeToManySelector ifNotNil: [ (aNewObject perform: oppositeToManySelector) uncheckedAdd: owner ].
	oppositeToOneSelector ifNotNil: [
			| oppositeGetter otherOwner |
			oppositeGetter := oppositeToOneSelector allButLast asSymbol.
			otherOwner := aNewObject perform: oppositeGetter.
			otherOwner == owner ifFalse: [
					otherOwner ifNotNil: [ otherOwner perform: slotSelector with: nil ].
					aNewObject perform: oppositeToOneSelector with: owner ] ].
	OPUMLLinkSupport propagateAdd: aNewObject on: owner toSupersets: supersetSelectors.
	isComposite ifTrue: [
			OPUMLLinkSupport
				attachComposite: aNewObject
				toOwner: owner
				slot: slotSelector
				isNamespaceMember: isNamespaceMember ]
]

{ #category : 'configuring' }
OPUMLToOneLink >> beComposite [

	isComposite := true
]

{ #category : 'configuring' }
OPUMLToOneLink >> beNamespaceMember [

	isNamespaceMember := true
]

{ #category : 'private' }
OPUMLToOneLink >> detachOld: anOldObject [

	isComposite ifTrue: [ OPUMLLinkSupport detachComposite: anOldObject fromOwner: owner slot: slotSelector ].
	oppositeToManySelector ifNotNil: [ (anOldObject perform: oppositeToManySelector) uncheckedRemove: owner ].
	oppositeToOneSelector ifNotNil: [
			| oppositeGetter |
			oppositeGetter := oppositeToOneSelector allButLast asSymbol.
			(anOldObject perform: oppositeGetter) == owner ifTrue: [ anOldObject perform: oppositeToOneSelector with: nil ] ].
	OPUMLLinkSupport cascadeRemove: anOldObject on: owner fromSlot: slotSelector
]

{ #category : 'initialization' }
OPUMLToOneLink >> initialize [

	super initialize.
	isComposite := false.
	isNamespaceMember := false.
	supersetSelectors := #(  )
]

{ #category : 'configuring' }
OPUMLToOneLink >> oppositeToMany: aSelector [

	oppositeToManySelector := aSelector
]

{ #category : 'configuring' }
OPUMLToOneLink >> oppositeToOne: aSelector [

	oppositeToOneSelector := aSelector
]

{ #category : 'initialization' }
OPUMLToOneLink >> setOwner: anOwner slot: aSlotSelector [

	owner := anOwner.
	slotSelector := aSlotSelector
]

{ #category : 'configuring' }
OPUMLToOneLink >> supersetSelectors: aCollection [

	supersetSelectors := aCollection asArray
]

{ #category : 'updating' }
OPUMLToOneLink >> updateFrom: anOldObject to: aNewObject [

	anOldObject = aNewObject ifTrue: [ ^ aNewObject ].
	anOldObject ifNotNil: [ self detachOld: anOldObject ].
	aNewObject ifNotNil: [ self attachNew: aNewObject ].
	^ aNewObject
]
