"
An Element is a constituent of a model. As such, it has the capability of owning other Elements.
"
Class {
	#name : 'OPUMLElement',
	#superclass : 'OPUMLMetaElement',
	#instVars : [
		'ownedComments'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'operations' }
OPUMLElement >> allOwnedElements [
	"The query allOwnedElements() gives all of the direct and indirect ownedElements of an Element."
	
	"{OCL} result = (ownedElement->union(ownedElement->collect(e | e.allOwnedElements()))->asSet())"
	
	| result visited queue |
	result := OrderedCollection new.
	visited := IdentitySet with: self identity.
	queue := OrderedCollection withAll: self ownedElements.
	[ queue isNotEmpty ] whileTrue: [
			| current |
			current := queue removeFirst.
			(visited includes: current) ifFalse: [
					visited add: current.
					result add: current.
					queue addAll: current ownedElements ] ].
	^ result asArray

]

{ #category : 'operations - stubs' }
OPUMLElement >> allOwnedElementsStub [
	"The query allOwnedElements() gives all of the direct and indirect ownedElements of an Element."
	
	"{OCL} result = (ownedElement->union(ownedElement->collect(e | e.allOwnedElements()))->asSet())"
	
	self notYetImplemented

]

{ #category : 'initialization' }
OPUMLElement >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLElement >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Element put: self.
]

{ #category : 'operations - stubs' }
OPUMLElement >> mustBeOwnedStub [
	"The query mustBeOwned() indicates whether Elements of this type must have an owner. Subclasses of Element that do not require an owner must override this operation."
	
	"{OCL} result = (true)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLElement >> ownedComments [
	"The Comments owned by this Element."
	^ ownedComments ifNil: [ ownedComments := (OPUMLToManyLinks on: self identity) slotSelector: #ownedComments; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLElement >> ownedComments: aComment [
	"The Comments owned by this Element."
	self ownedComments replaceAllWith: aComment
]

{ #category : 'accessing' }
OPUMLElement >> ownedElements [
	"The Elements owned by this Element."
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	^ self ownedComments asArray
]

{ #category : 'accessing' }
OPUMLElement >> owner [
	"The Element that owns this Element."
	^ self identity compositeOwner
]
